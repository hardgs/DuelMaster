-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51554871, "Kayenn, the Master Magma Blacksmith", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your Graveyard; all face-up \"Laval\" monsters you currently control gain 400 ATK.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "laval" }, kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
