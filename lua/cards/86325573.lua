-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86325573, "Battlin' Boxer Big Bandage", function(c)
  c:continuous{
    range = { "monster" },
    description = "Once per turn, this card cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "grave", "banished" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Battlin' Boxer\" monster in your Graveyard, or 1 of your banished \"Battlin' Boxer\" monsters, that has a Level; all \"Battlin' Boxer\" monsters you currently control become that monster's current Level.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "battlin' boxer" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
