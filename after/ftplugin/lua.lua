vim.keymap.set("i", ";pmcpp", function()
	vim.snippet.expand([[
workspace "${1:solution}"
   configurations { "Debug", "Release" }

project "${2:project}"
   kind "ConsoleApp"
   language "C++"
   targetdir "bin/%{cfg.buildcfg}"

   files { "**.hpp", "**.cpp" }

   filter "configurations:Debug"
      defines { "DEBUG" }
      symbols "On"

   filter "configurations:Release"
      defines { "NDEBUG" }
      optimize "On"
    ]])
end, { buffer = true })

vim.keymap.set("i", ";pmc", function()
	vim.snippet.expand([[
workspace "${1:solution}"
   configurations { "Debug", "Release" }

project "${2:project}"
   kind "ConsoleApp"
   language "C"
   targetdir "bin/%{cfg.buildcfg}"

   files { "**.h", "**.c" }

   filter "configurations:Debug"
      defines { "DEBUG" }
      symbols "On"

   filter "configurations:Release"
      defines { "NDEBUG" }
      optimize "On"
    ]])
end, { buffer = true })
