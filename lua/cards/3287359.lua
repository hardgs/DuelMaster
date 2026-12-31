-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3287359, "Magical Musket Mastermind Caspar", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned: You can take 2 \"Magical Musket\" cards from your hand and/or Deck, including a monster, Special Summon 1 of those monsters, and Set the other card to your opponent's field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local pick = kit.pick(g, { t = "search", who = "me", where = "deck", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, "Choose a monster to Special Summon")
      for i, h in ipairs(pick) do
        if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "attack" }) end
      end
    end,
  }
end)
