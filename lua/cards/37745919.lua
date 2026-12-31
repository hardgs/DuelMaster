-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37745919, "Junk Box", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Select and Special Summon 1 Level 4 or lower \"Morphtronic\" monster from your Graveyard. Destroy it during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "morphtronic" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
