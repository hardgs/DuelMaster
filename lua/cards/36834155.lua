-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36834155, "Photon Pirate", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish 1 \"Photon\" monster from your Graveyard; this card gains 1000 ATK until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "photon" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
