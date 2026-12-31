-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64211118, "Firewall Dragon Darkfluid - Neo Tempest Terahertz", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 Cyberse monster from your Deck or Extra Deck to the GY, and if you do, this card gains the Attribute of that monster sent to the GY, also it gains 2500 ATK.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 2500, dur = "end_turn" })
    end,
  }
end)
