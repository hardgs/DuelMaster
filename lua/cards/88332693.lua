-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88332693, "Assault Mode Zero", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 Synchro Monster; Special Summon 1 \"/Assault Mode\" monster from your hand whose name includes the Tributed monster's name. (This is treated as a Special Summon with \"Assault Mode Activate\".) During your Main Phase: You can banish this card from your GY; Set 1 \"Assault Mode Activate\" directl",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", isSynchro = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "/assault mode" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "assault mode activate" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { names = { "assault mode activate" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
