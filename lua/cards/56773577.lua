-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56773577, "Necrovalley Temple", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "While a \"Gravekeeper's\" monster(s) and \"Necrovalley\" are both on the field, monsters your opponent controls lose 500 ATK/DEF.",
    stat = { atk = -500, def = -500 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ names = { "gravekeeper's", "necrovalley" }, kind = "monster" }, t, g) end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card in your possession is destroyed by an opponent's effect and sent to your GY: You can Set 1 \"Necrovalley\" Spell/Trap directly from your Deck, except \"Necrovalley Temple\".",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "necrovalley" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
