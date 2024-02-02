import styled from "@emotion/styled";
import { type FC } from "react";
import { Swiper, SwiperSlide } from "swiper/react";
import { Autoplay, Navigation } from "swiper/modules";

import partenaires from "../data/partenaires";

// Import Swiper styles
import "swiper/css";
import "swiper/css/autoplay";

const PartnersSlider: FC = () => {
  return (
    <Wrapper>
      <Swiper
        slidesPerView={5}
        autoplay={{
          delay: 2500,
          disableOnInteraction: false,
        }}
        className="swiper-2"
        spaceBetween={30}
        navigation={false}
        modules={[Autoplay, Navigation]}
      >
        {partenaires.map((partenaire) => (
          <SwiperSlide key={partenaire.id}>
            <Image src={partenaire.url} alt={partenaire.name}/>
          </SwiperSlide>
        ))}
      </Swiper>
    </Wrapper>
  );
};

export default PartnersSlider;

const Wrapper = styled.div`
  background-color: #fff;
  margin: 0 -2rem;
  .swiper-2 {
    padding: 1rem 2rem;
    text-align: center;
  }
`;

const Image = styled.img`
  width: 12rem;
  height: 5rem;
  margin: 1rem 0;
`;
