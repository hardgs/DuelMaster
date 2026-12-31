-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25435080, "Blackwing - Bombardment", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 \"Blackwing\" monster to select 1 face-up Synchro Monster you control. That Synchro Monster gains ATK equal to the Tributed monster's ATK, until the End Phase.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "blackwing" }, kind = "monster", isSynchro = true, faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
