-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19828680, "Contract with the Void", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "If you have 3 or more other cards in your hand: Discard your entire hand, then you can Special Summon 1 \"Infernity\" monster or 1 Level 8 DARK Dragon Synchro Monster from your GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "infernity" }, race = "Dragon", attribute = "DARK", kind = "monster", level = 8, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
