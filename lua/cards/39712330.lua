-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39712330, "Cry Havoc!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "You can remove from play 1 monster from your Graveyard to Normal Summon or Set 1 Normal Monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, zone = "monster" })
    end,
  }
end)
