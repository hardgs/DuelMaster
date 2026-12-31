-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67752972, "Wattkyuki", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly.",
    props = { "direct_attack" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card inflicts battle damage to your opponent by a direct attack: You can shuffle both 1 \"Watt\" Tuner from your GY and 1 face-up non-Tuner Thunder monster you control into the Deck, and if you do, Special Summon 1 \"Watt\" Synchro Monster from your Extra Deck, except \"Wattkyuki\".",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "watt" }, race = "Thunder", kind = "monster", nonTuner = true, faceUp = true }, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "watt" }, kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
