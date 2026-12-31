-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9925982, "Black Wing Revenge", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    mandatory = true,
    description = "When a Winged Beast-Type monster you control is destroyed by battle and sent to the Graveyard: Special Summon 2 \"Blackwing - Black Crest Tokens\" (Winged Beast-Type/DARK/Level 2/ATK 0/DEF 800).",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ race = "Winged Beast", kind = "monster" }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Blackwing - Black Crest Tokens", atk = 0, def = 0, level = 2, attribute = "DARK" })
    end,
  }
end)
