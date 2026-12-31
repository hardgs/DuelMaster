-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65889305, "Argostars - Lightning Tydeu", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "While this card is face-up in the Spell & Trap Zone, Warrior monsters you control gain 500 ATK/DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Warrior", kind = "spelltrap", faceUp = true }, t, g) end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can discard 1 card; Special Summon this card as an Effect Monster (Warrior/LIGHT/Level 4/ATK 2000/DEF 2000) with the following effect (this card is also still a Trap), then you can add 1 \"Argostars\" card from your Deck to your hand, except \"Argostars - Lightning Tydeu\".",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "argostars" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
