// GENERATED from 17228908.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(17228908, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All monsters on the field lose 500 ATK and DEF, except Dinosaur-Type monsters.",
    stat: {
      atk: -500,
      def: -500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Dinosaur",
        kind: "monster",
      }, t, g);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if a Dinosaur-Type monster is Normal or Special Summoned (except during the Damage Step): You can Special Summon 1 \"Jurraegg Token\" (Dinosaur-Type/EARTH/Level 1/ATK 0/DEF 0) to your opponent's field in Defense Position. While your opponent controls a Token, they cannot target monsters on the field w",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Jurraegg",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
        pos: "defense",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if a Normal Monster(s) on the field would be destroyed by battle or card effect, you can destroy that many Dinosaur-Type monsters in your hand and/or Deck instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Dinosaur",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Lost World" });
