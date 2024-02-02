import { type FC, useEffect, useRef, useState } from "react";
import styled from "@emotion/styled";
import { motion, AnimatePresence } from "framer-motion";
import ToggleSwitch from "./Toggle";

type AnimatedTextProps = {
  isEcoMode: boolean;
};

const AnimatedText: FC<AnimatedTextProps> = ({ isEcoMode }) => {
  const [textAnimation, setTextAnimation] = useState<number>(0);
  const timer = useRef<any>(null);
  useEffect(() => {
    timer.current = setInterval(() => {
      textAnimation >= 2
        ? setTextAnimation((v) => 0)
        : setTextAnimation((v) => v + 1);
    }, 0.9 * 1000);

    return () => {
      clearInterval(timer.current);
    };
  }, [textAnimation]);
  return (
    <Wrapper>
      <TextWrapper>
        <Text color="var(--text-primary)">
          {isEcoMode
            ? "Bravo, vous avez économisé,"
            : "NOTRE SITE EST écoconçu ,"}
        </Text>
        <AnimatePresence mode="wait">
          {textAnimation === 0 ? (
            <Text
              key={"text1"}
              initial={{ opacity: 1, y: -70 }}
              animate={{ y: 0 }}
              transition={{
                duration: 0.1,
              }}
              exit={{
                opacity: 0,
              }}
              color={isEcoMode ? "black" : "#58D5BC"}
            >
              {isEcoMode ? "le taux" : "cliquer,"}
            </Text>
          ) : textAnimation === 1 ? (
            <Text
              key={"text2"}
              initial={{ opacity: 1, y: 70 }}
              animate={{ y: 0 }}
              transition={{
                duration: 0.1,
              }}
              exit={{
                opacity: 0,
              }}
              color={isEcoMode ? "black" : "#E1C21B"}
            >
              {isEcoMode ? "de carbone" : "participer,"}
            </Text>
          ) : (
            <Text
              key={"text3"}
              initial={{ opacity: 1, y: 70 }}
              animate={{ y: 0 }}
              transition={{
                duration: 0.1,
              }}
              exit={{
                opacity: 0,
              }}
              color={isEcoMode ? "black" : "#00BFFF"}
            >
              {isEcoMode ? "dégagé par ce site" : "Protèger l'envirenement,"}
            </Text>
          )}
        </AnimatePresence>
      </TextWrapper>
    </Wrapper>
  );
};

export default AnimatedText;

const Wrapper = styled.div`
  display: flex;
  align-items: center;
  margin: 6rem 0 4rem 10rem;
`;

const TextWrapper = styled.div`
  display: flex;
  align-items: center;
  gap: 10px;
`;

const Text = styled(motion.div)`
  font-weight: 500;
  font-size: 2.5rem;
  line-height: 55px;
  text-transform: uppercase;
  width: fit-content;
  color: ${(props) => props.color};
`;

const Toggle = styled(motion.div)`
  position: absolute;
  right: 300px;
`;
