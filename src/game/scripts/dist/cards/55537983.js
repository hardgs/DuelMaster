// GENERATED from 55537983.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(55537983, (c) => {
  c.continuous({
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle or card effects while your opponent controls any face-down monsters or you control a \"Mimighoul\" monster other than \"Mimighoul Master\".",
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Mimighoul\" monster from your Deck to your hand, except \"Mimighoul Master\".",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["mimighoul"],
            exclude: "mimighoul master",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Mimighoul Master" });
