local M = {}

function M.parse(target)
	local link = target
	local alias = link:match("|(.*)$")
	if alias then
		link = link:sub(1, #link - #alias - 1)
	end
	local name, anchor = link:match("^([^#]*)#(.*)$")
	name = name or link
	local block, heading
	if anchor then
		block = anchor:match("^%^(.+)$")
		heading = not block and anchor or nil
	end
	return { name = vim.trim(name), heading = heading, block = block, alias = alias }
end

function M.vault_root(bufname)
	local ws = _G.Obsidian and _G.Obsidian.workspace
	if ws and ws.path then
		return vim.fs.normalize(tostring(ws.path))
	end
	local dir = vim.fs.dirname(bufname)
	local marker = vim.fs.find(".obsidian", { upward = true, path = dir, type = "directory" })[1]
	if marker then
		return vim.fs.dirname(marker)
	end
	return dir
end

local cache = { root = nil, by_base = nil, by_rel = nil }

function M.invalidate()
	cache.by_base = nil
end

local function index(root)
	if cache.by_base and cache.root == root then
		return cache.by_base, cache.by_rel
	end
	local by_base, by_rel = {}, {}
	for _, path in ipairs(vim.fn.globpath(root, "**/*.md", true, true)) do
		path = vim.fs.normalize(path)
		local rel = path:sub(#root + 2)
		by_rel[rel:lower()] = path
		local base = vim.fs.basename(path):gsub("%.md$", ""):lower()
		if not by_base[base] then
			by_base[base] = path
		end
	end
	cache.root, cache.by_base, cache.by_rel = root, by_base, by_rel
	return by_base, by_rel
end

function M.path_for(name, cur_path)
	if name == "" then
		return cur_path
	end
	local root = M.vault_root(cur_path)
	local by_base, by_rel = index(root)
	local key = name:lower():gsub("%.md$", "")
	return by_rel[key .. ".md"] or by_base[vim.fs.basename(key)]
end

function M.read_lines(path)
	local buf = vim.fn.bufnr(path)
	if buf ~= -1 and vim.api.nvim_buf_is_loaded(buf) then
		return vim.api.nvim_buf_get_lines(buf, 0, -1, false)
	end
	local f = io.open(path, "r")
	if not f then
		return nil
	end
	local content = f:read("*a")
	f:close()
	return vim.split(content, "\n", { plain = true })
end

local function strip_frontmatter(lines)
	if lines[1] ~= "---" then
		return lines
	end
	for i = 2, #lines do
		if lines[i] == "---" then
			return vim.list_slice(lines, i + 1)
		end
	end
	return lines
end

local function norm_heading(s)
	return vim.trim(s:gsub("[%*_`%[%]]", "")):lower()
end

function M.extract(lines, spec)
	lines = strip_frontmatter(lines)
	if spec.heading then
		local want = norm_heading(spec.heading)
		local start, level
		for i, line in ipairs(lines) do
			local hashes, text = line:match("^(#+)%s+(.*)$")
			if hashes then
				if start and #hashes <= level then
					return vim.list_slice(lines, start, i - 1)
				end
				if not start and norm_heading(text) == want then
					start, level = i, #hashes
				end
			end
		end
		return start and vim.list_slice(lines, start, #lines) or nil
	end
	if spec.block then
		local pat = "%^" .. vim.pesc(spec.block) .. "%s*$"
		for i, line in ipairs(lines) do
			if line:match(pat) then
				local anchor = i
				if vim.trim(line) == "^" .. spec.block then
					anchor = i - 1
				end
				local first, last = anchor, anchor
				while first > 1 and vim.trim(lines[first - 1]) ~= "" and not lines[first - 1]:match("^#+%s") do
					first = first - 1
				end
				while last < #lines and vim.trim(lines[last + 1]) ~= "" and not lines[last + 1]:match("^#+%s") do
					last = last + 1
				end
				local out = vim.list_slice(lines, first, last)
				for j, l in ipairs(out) do
					out[j] = l:gsub("%s*%^" .. vim.pesc(spec.block) .. "%s*$", "")
				end
				return out
			end
		end
		return nil
	end
	local first, last = 1, #lines
	while first <= last and vim.trim(lines[first]) == "" do
		first = first + 1
	end
	while last >= first and vim.trim(lines[last]) == "" do
		last = last - 1
	end
	return vim.list_slice(lines, first, last)
end

return M
