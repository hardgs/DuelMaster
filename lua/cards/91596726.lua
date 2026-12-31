-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91596726, "Dark Crusader", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 DARK monster from your hand to the Graveyard; this card gains 400 ATK.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { attribute = "DARK", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
