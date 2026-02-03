local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Scripts Hub",
   LoadingTitle = "Loading System...",
   LoadingSubtitle = "by Minhlord",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "ScriptsHubConfig", 
      FileName = "HubConfig"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = false, -- Currently disabled as per your request
})

-- Create Main Tab
local MainTab = Window:CreateTab("Main Home", 4483362458) 

-- Create Section
local Section = MainTab:CreateSection("Available Scripts")

-- Bee Swarm Simulator Button
local Button = MainTab:CreateButton({
   Name = "Bee Swarm Simulator (Atlas)",
   Callback = function()
       -- Execute the script from the provided link
       loadstring(game:HttpGet("https://raw.githubusercontent.com/minhproacc-ship-it/rblxhb/refs/heads/main/bss.lua"))()
       
       -- Notification on execution
       Rayfield:Notify({
          Title = "Executed!",
          Content = "Bee Swarm Simulator script has been loaded.",
          Duration = 3,
          Image = 4483362458,
       })
   end,
})
