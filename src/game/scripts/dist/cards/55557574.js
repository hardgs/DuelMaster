// GENERATED from 55557574.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55557574, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During the Main or Battle Phase: Immediately after this effect resolves, Normal Summon 1 Level 10 monster, or, if you control \"Queen's Knight\", \"King's Knight\", and \"Jack's Knight\", you can apply this effect instead.\n● Add 1 Level 10 non-DARK monster with ? ATK from your Deck to your hand, then, imm",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            attribute: "DARK",
            kind: "monster",
            level: 10,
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
}, { name: "Thunderspeed Summon" });
