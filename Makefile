.PHONY: skills-check skills-update clean

# 调用官方项目级 check（只读检查；1.12.2 起不再写文件，发现可更新/缺失/本地改动时退出码为 1）
skills-check:
	NPM_CONFIG_LOGLEVEL=warn npx skills@latest check --project

# 更新当前项目的 skills（同步更新 skills-lock.json）
skills-update:
	NPM_CONFIG_LOGLEVEL=warn npx skills@latest update --project

# 清理被 gitignore 的未跟踪内容（scratch/、data/ 下的临时文件）
clean:
	@echo "将清理以下未跟踪内容："
	git clean -ndX
	git clean -fdX
