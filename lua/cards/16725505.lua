-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16725505, "Speedroid Red-Eyed Dice", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can target 1 \"Speedroid\" monster you control, except \"Speedroid Red-Eyed Dice\", and declare a Level from 1 to 6; it becomes that Level until the end of this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "speedroid", "speedroid red-eyed dice" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
