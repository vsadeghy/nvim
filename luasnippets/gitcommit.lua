--- stylua: ignore
---@diagnostic disable: undefined-global
return {
	s("cc", fmt("{}({}): {}", { i(1, "type"), i(2, "scope"), i(3, "title") })),
	s("build", fmt("build({}): {}", { i(1, "scope"), i(2, "title") })),
	s("chore", fmt("chore({}): {}", { i(1, "scope"), i(2, "title") })),
	s("ci", fmt("ci({}): {}", { i(1, "scope"), i(2, "title") })),
	s("docs", fmt("docs({}): {}", { i(1, "scope"), i(2, "title") })),
	s("feat", fmt("feat({}): {}", { i(1, "scope"), i(2, "title") })),
	s("fix", fmt("fix({}): {}", { i(1, "scope"), i(2, "title") })),
	s("perf", fmt("perf({}): {}", { i(1, "scope"), i(2, "title") })),
	s("refactor", fmt("refactor({}): {}", { i(1, "scope"), i(2, "title") })),
	s("style", fmt("style({}): {}", { i(1, "scope"), i(2, "title") })),
	s("test", fmt("test({}): {}", { i(1, "scope"), i(2, "title") })),

	s("co", fmt("Co-authored-by: {} <{}>", { i(1, "name"), i(2, "email") })),
	s("si", fmt("Signed-off-by: {} <{}>", { i(1, "name"), i(2, "email") })),
	s("on", fmt("On-behalf-of: {} <{}>", { i(1, "name"), i(2, "email") })),
}
