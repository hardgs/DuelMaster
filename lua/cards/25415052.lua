-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25415052, "Shinobaroness Peacock", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    description = "If this card is Ritual Summoned: You can shuffle up to 3 Spell/Trap Cards your opponent controls into the Deck, then you can Special Summon 1 Level 4 or lower Spirit monster from your Deck, ignoring its Summoning conditions.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 3 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
