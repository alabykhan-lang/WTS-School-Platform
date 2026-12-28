import Image from "next/image";
import Link from "next/link";
import type { Metadata } from "next";
import { NewsCard } from "./_components/NewsCard";
import { createPageMetadata } from "./_components/page-metadata";
import { alumni, eventPhotos, galleryImages, programmes, proprietorPhoto, school } from "./_components/site-data";
import { getIndexablePublicNewsItems } from "../data/news";

import { ArrowRight, MapPin, MessageCircle, Navigation, CalendarDays, GraduationCap, Heart } from "lucide-react";
import "./welcome.css";

export const metadata: Metadata = {
  ...createPageMetadata({
    title: "Way to Success Standard Schools | Ejigbo, Osun State",
    socialTitle: "Way to Success Standard Schools | Ejigbo, Osun State",
    description: "Way to Success Standard Schools in Ejigbo, Osun State offers quality education with discipline from Creche through Senior Secondary School. Explore admissions, academics and school life.",
    path: "/",
    image: "/images/graduation.webp",
    imageAlt: "Way to Success Standard Schools graduating class at their valedictory celebration",
    keywords: ["Way to Success Standard Schools Ejigbo", "school in Osun State", "Creche to SS 3 school"],
  }),
  title: { absolute: "Way to Success Standard Schools | Ejigbo, Osun State" },
};

export default function Home() {
  const latestNews = getIndexablePublicNewsItems().slice(0, 3);

  const directions = `https://www.google.com/maps/dir/?api=1&destination=${encodeURIComponent(`${school.name}, ${school.address}`)}`;

  return (
    <main id="main-content" className="welcome">
      <section className="wIntro">
        <div className="wWrap wSplit">
          <div>
            <small>Ejigbo · Osun State</small>
            <h1>Way to Success <em>Standard Schools</em></h1>
            <p>From Creche to Senior Secondary School, children learn, make friends and grow up together here in Ifedapo.</p>
            <div className="wActions">
              <Link href="/admissions">Admissions <ArrowRight /></Link>
              <a href="#stages">Explore our school</a>
            </div>
          </div>
          <Image priority src="/images/graduation.webp" alt="Way to Success graduates together at their valedictory celebration" width={1536} height={1152} sizes="(max-width: 800px) 92vw, 47vw" />
        </div>
      </section>
      <div className="wFacts"><div className="wWrap">
        <span><GraduationCap />Creche to SS3</span><span><CalendarDays />Est. 2017</span>
        <span><MapPin />Ifedapo, Ejigbo</span><span><Heart />{school.motto}</span>
      </div></div>

      <section className="wFoam"><div className="wWrap wBlock">
        <small>What we believe</small><h2>Our philosophy</h2>
        <p className="wLongCopy">At Way to Success Standard Schools, we believe education is a transformative force that nurtures lifelong learners, critical thinkers, and responsible citizens. We are committed to providing a holistic learning environment where students develop intellectual curiosity, moral integrity, and social responsibility. Through innovative teaching methods, character-building programmes, and a strong partnership with families and the community, we prepare our students to excel academically and contribute meaningfully to society. Our philosophy is rooted in the belief that every child has unique potential, and it is our duty to nurture and guide them toward achieving excellence in all aspects of life.</p>
      </div></section>

      <section className="wWrap wBlock" id="stages">
        <small>Academics</small><h2>Three stages of learning</h2>
        <div className="wGrid">
          {programmes.map(({ title, range, text }, i) => (
            <article key={title}>
              <StageArt stage={i} />
              <h3>{title}</h3><b>{range}</b><p>{text}</p>
            </article>
          ))}
        </div>
        <Link href="/academics">Explore academics <ArrowRight /></Link>
      </section>

      <section className="wFoam"><div className="wWrap wBlock wProprietor">
        <Image src={proprietorPhoto} alt="Yekeen Samad Tunde" width={340} height={425} sizes="(max-width: 378px) 90vw, 340px" />
        <div>
          <small>A message from the proprietor</small><h2>Yekeen Samad Tunde</h2>
          <p>We give thanks to Almighty Allah for how far the school has come since 2017. From a little beginning, it has grown into an institution recognised for excellence, discipline and quality education. Teachers are its heartbeat: a school is only as strong as the people who teach within its walls.</p>
          <blockquote><p>“When you want to go fast, go alone; when you want to go far, go together.”</p></blockquote>
          <p>To our pioneer SS3 class:</p>
          <blockquote><p>“You are not merely graduating; you are writing history. You are the first fruits of a vision that began in 2017.”</p></blockquote>
          <p>Carry forward discipline, integrity, resilience, hard work, respect, moral excellence and the fear of Allah.</p>
          <blockquote>
            <p>“Education may not immediately make you rich, but it will make you valuable wherever you find yourself.”</p>
            <p>“Remain focused. Remain disciplined. Remain prayerful.”</p>
            <p>“Success is not measured by how high you climb, but by how many lives you uplift while climbing.”</p>
          </blockquote>
        </div>
      </div></section>

      <section className="wWrap wBlock">
        <small>School history</small><h2>Our journey</h2>
        <p className="wLongCopy">The Making of Tomorrow — From Humble Beginnings to Limitless Horizons.</p>
        <ol className="wTimeline" role="list">
          <li><h3>2017</h3><p>Founded on 11 September 2017 at Ope Olori Meji, Ejigbo, with the dedication of our pioneer teachers and the support of benefactor Alhaji M. Y. Titilope.</p></li>
          <li><h3>2020</h3><p>The school relocated to its permanent site in Ifedapo Community.</p></li>
          <li><h3>Today</h3><p>Our campus spans over an acre and includes classrooms, a multipurpose hall, laboratories, an ICT centre and a library. Learners take part in academic, sporting and extracurricular competitions at local and state levels.</p></li>
        </ol>
      </section>

      <section className="wFoam" aria-labelledby="w-alumni-heading"><div className="wWrap wBlock">
        <small>Our first graduating class</small><h2 id="w-alumni-heading">Pioneer SS3 Graduating Class 2025/2026</h2>
        <p className="wLongCopy">“Together we leave, forever grateful. Together we rise, ready for tomorrow.”</p>
        <div className="wAlumniGrid">
          {alumni.slice(0, 8).map(({ name, ambition, photo }) => (
            <article key={photo}>
              <Image src={photo} alt="" width={320} height={400} loading="lazy" sizes="(max-width: 800px) 45vw, (max-width: 1244px) 23vw, 280px" />
              <h3>{name}</h3>
              <p>{ambition}</p>
            </article>
          ))}
        </div>
        <Link href="/about#alumni">Meet our alumni <ArrowRight /></Link>
      </div></section>

      <section className="wWrap wBlock">
        <small>In pictures</small><h2>Explore the gallery</h2>
        <div className="wGalleryPreview">
          {[
            ["competitions", "Moments of focus, teamwork and achievement"],
            ["sports", "Discipline, teamwork and competing with courage and respect"],
            ["excursions", "Learning beyond the classroom"],
            ["others", "Joy, growth, creativity and community"],
          ].map(([category, caption]) => {
            const photo = galleryImages.find(image => image.category === category);
            return photo && (
              <figure key={category}>
                <div><Image src={photo.src} alt={photo.alt} fill sizes="(max-width: 800px) 45vw, (max-width: 1244px) 22vw, 270px" /></div>
                <figcaption><strong>{photo.categoryLabel}</strong>{caption}</figcaption>
              </figure>
            );
          })}
        </div>
        <Link href="/gallery">See the full gallery <ArrowRight /></Link>
      </section>

      <section className="wAnthem"><div className="wWrap">
        <h2>School anthem</h2>
        <div className="wStanzas">
          <p>Way to Success, Nigeria&apos;s most vibrant school.<br />
            We are pious, prayerful, progressive,<br />
            Attainment in all endeavours.<br />
            Forward ever, backward never.</p>
          <p>For learning and creation,<br />
            Way to Success, I cherish.<br />
            There is only one way to success in the universe;<br />
            Another way to success is the counterfeit.<br />
            Way! Way!! Way!!!</p>
        </div>
      </div></section>

      <section className="wWhy"><div className="wWrap wSplit">
        <Image src="/images/students.webp" alt="WTS students in school uniform gathered outside" width={1536} height={1152} sizes="(max-width: 800px) 92vw, 45vw" />
        <div>
          <small>Why WTS</small><h2>How we support your child</h2>
          <p>Teachers check each learner’s progress regularly so they can see who needs more practice and who is ready to move ahead.</p>
          <p>We teach responsibility through everyday habits, from listening to classmates to taking care of shared spaces.</p>
          <Link href="/about">About our school <ArrowRight /></Link>
        </div>
      </div></section>

      <section className="wWrap wBlock">
        <small>School events</small><h2>Life at WTS</h2>
        <div className="wGrid">{[eventPhotos[0], eventPhotos[2], eventPhotos[5]].map(photo => (
          <Image key={photo.src} {...photo} width={1280} height={853} sizes="(max-width: 800px) 90vw, 30vw" />
        ))}</div>
        <Link href="/gallery#photos">View the gallery <ArrowRight /></Link>
      </section>
      {latestNews.length > 0 && (
        <section className="wNews"><div className="wWrap wBlock">
          <h2>Latest news</h2>
          <div className="newsGrid">{latestNews.map(item => <NewsCard key={item.id} item={item} />)}</div>
          <Link href="/news">All news <ArrowRight /></Link>
        </div></section>
      )}
      <section className="wVisit"><div className="wWrap">
        <small>Admissions</small><h2>Visit us in Ejigbo</h2>
        <p>Ask about your child’s class on WhatsApp or come to the school to apply.</p>
        <p>{school.address}</p>
        <div className="wActions">
          <a href={school.admissionsWhatsappHref}><MessageCircle />WhatsApp</a>
          <a href={directions}><Navigation />Directions</a>
        </div>
      </div></section>
    </main>
  );
}

function StageArt({ stage }: { stage: number }) {
  const jade = `url(#jade-${stage})`;
  const ink = `url(#ink-${stage})`;
  return (
    <svg className="wArt" viewBox="0 0 144 110" aria-hidden="true">
      <defs>
        <linearGradient id={`jade-${stage}`} x2="1" y2="1"><stop stopColor="var(--sea)"/><stop offset="1" stopColor="var(--deep)"/></linearGradient>
        <linearGradient id={`ink-${stage}`} x2="1" y2="1"><stop stopColor="var(--deep)"/><stop offset="1" stopColor="var(--night)"/></linearGradient>
      </defs>
      {stage === 0 && [[28,49],[72,49],[50,10]].map(([x,y], i) => (
        <g key={x} transform={`translate(${x} ${y})`}>
          <path d="M0 9 21 0 42 9 21 18Z" fill="var(--sea)"/>
          <path d="M0 9 21 18V48L0 39Z" fill={i === 1 ? ink : jade}/>
          <path d="M21 18 42 9V39L21 48Z" fill={i === 1 ? 'var(--night)' : ink}/>
          <circle cx="11" cy="28" r="5" fill="white"/>
        </g>
      ))}
      {stage === 1 && [2,1,0].map(i => (
        <g key={i} transform={`translate(${i === 1 ? 6 : 0} ${i*18})`}>
          <path d="M18 30V47L64 66 121 43V26Z" fill={i === 1 ? jade : ink}/>
          <path d="M64 53 119 31V40L64 62Z" fill="white"/>
          <path d="M18 30 75 8 121 26 64 49Z" fill={i === 1 ? ink : jade}/>
          <path d="M36 30 76 15" stroke="var(--sea)" strokeWidth="3"/>
        </g>
      ))}
      {stage === 2 && <>
        <path d="M36 41V76Q72 101 108 76V41Z" fill={jade}/>
        <path d="M7 39 72 12 137 39V46L72 74 7 46Z" fill="var(--night)"/>
        <path d="M7 39 72 12 137 39 72 67Z" fill={ink}/>
        <path d="M72 39 119 56V84" stroke="var(--sea)" strokeWidth="4" fill="none"/>
        <circle cx="72" cy="39" r="5" fill="var(--sea)"/><path d="M119 74 113 94H125Z" fill={jade}/>
      </>}
    </svg>
  );
}
