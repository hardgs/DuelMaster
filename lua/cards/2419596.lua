-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2419596, "Number 101: Silent Honor ARK - Soul Asylum", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 1 material from this card, then activate 1 of these effects; \u{25cf} Choose 1 Level 4 monster in your GY, except the detached material, and add 1 Level 4 monster with the same Type and Attribute, but a different name, from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
