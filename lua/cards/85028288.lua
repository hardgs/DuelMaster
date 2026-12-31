-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85028288, "Jurrac Titano", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted by Trap or monster effects.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 \"Jurrac\" monster with 1700 or less ATK from your Graveyard; this card gains 1000 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "jurrac" }, kind = "monster", atkMax = 1700 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
