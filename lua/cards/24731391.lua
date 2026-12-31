-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24731391, "Cyberse Magician", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles a Link Monster, it gains 1000 ATK during that damage calculation only.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card in your possession is destroyed by an opponent's card effect: You can add 1 Cyberse monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
