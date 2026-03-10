return {
    name = "utctimerightnow",
    version = "1.0.0",
    homepage = "https://git.servidordomal.fun/robogg133/utctimerightnow",
    description = "show utc time now ",
    maintainers = { "robogg133" },
    build_depends = {
        { name = "go", version = ">=1.25.3" }
    },
    runtime_depends = {
    },
    license = { "MIT" },

    sources = {
        "git+https://git.servidordomal.fun/robogg133/utctimerightnow.git"
    },


    build = function()
        os.execute('go build -trimpath -ldflags="-s -w" -o utctimerightnow ./sources/utctimerightnow/main.go')
    end,

    install = function()
        install("utctimerightnow", "/usr/bin/utctimerightnow")
        install("./sources/utctimerightnow/LICENSE", "/usr/share/licenses/utctimerightnow/LICENSE")
    end

}
