-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39512984, "Gem-Knight Master Diamond", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 100 ATK for each \"Gem-\" monster in your Graveyard.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "gem-" }, kind = "monster" } }, g) end },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can banish 1 Level 7 or lower \"Gem-Knight\" Fusion Monster from your Graveyard; until the End Phase, this card's name becomes that monster's, and replace this effect with that monster's original effects.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "gem-knight" }, kind = "monster", levelMax = 7, isFusion = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
