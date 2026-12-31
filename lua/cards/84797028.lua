-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84797028, "Clockwork Night", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All face-up monsters on the field become Machine monsters. Machine monsters you control gain 500 ATK/DEF, also Machine monsters your opponent controls lose 500 ATK/DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Machine", kind = "monster", faceUp = true }, t, g) end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY, then discard 1 card; add 1 EARTH Machine monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = {} }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
