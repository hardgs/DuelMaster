-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3376703, "Arcana Force V - The Hierophant", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card; this turn, your opponent cannot activate cards or effects when an \"Arcana Force\" monster(s) is Summoned to your field.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Summoned: Toss a coin.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Heads: Special Summon 1 Level 4 or lower \"Arcana Force\" monster from your Deck w", "Tails: Special Summon 1 \"Arcana Force\" monster from your Deck to your opponent's" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "arcana force" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 2 then
        local pick = kit.pick(g, { t = "search", who = "me", where = "deck", filter = { names = { "arcana force" }, kind = "monster" }, n = { min = 1, max = 1 } }, "Choose a monster to Special Summon")
        for i, h in ipairs(pick) do
          if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "attack" }) end
        end
      end
    end,
  }
end)
