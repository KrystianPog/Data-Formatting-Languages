<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">

<html>
<script src="CV_kod.js"></script>
<head>
<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}
html {
  height: 100%;  
}

body {
  min-height: 100%;  
  background: #eee;
  font-family: 'Lato', sans-serif;
  font-weight: 400;
  color: #222;
  font-size: 14px;
  line-height: 26px;
  padding-bottom: 50px;
}

.container {
  max-width: 700px;   
  background: #fff;
  margin: 0px auto 0px; 
  box-shadow: 1px 1px 2px #DAD7D7;
  border-radius: 3px;  
  padding: 40px;
  margin-top: 20px;
}

.header {
  margin-bottom: 30px;
}

.buttons {
  display: inline-block;
  width: 100%;
  overflow: hidden;
  margin-bottom: 30px;
  text-align: center;
}

button {
  float: left;
  display: block;
  color: #54AFE4;
  background-color: #333;
  text-align: center;
  padding: 14px 16px;
  text-decoration: none;
  font-size: 17px;
  width: 50%;
  border: 0px;
}
  
button.style_1 {
  background-color: #54AFE4;
  color: white;
}

.photo img{
  width: 15%;
  float: right;
}

.full-name {
  font-size: 40px;
  text-transform: uppercase;
  margin-top: 10px;
  margin-bottom: 20px;
}

.first-name {
  font-weight: 700;
}

.last-name {
  font-weight: 300;
}

.email ,
.phone ,
.linkedin ,
.github ,
.place{
  color: #999;
  font-weight: 300;
}

.separator {
  height: 10px;
  display: inline-block;
  border-left: 2px solid #999;
  margin: 0px 10px;
}

.position {
  font-weight: bold;
  display: inline-block;
  margin-right: 10px;
  text-decoration: underline;
}

a {
  text-decoration: underline;
  color: #000;
}

a:hover {
  font-style: italic;
  color: #000;
}

.details {
  line-height: 20px;
}
  
.section {
  margin-bottom: 30px;  
}

.section:last-of-type {
  margin-bottom: 0px;  
}

.section__title {
  letter-spacing: 2px;
  color: #54AFE4;
  font-weight: bold;
  margin-bottom: 10px;
  text-transform: uppercase;
}

.section__list-item {
  margin-bottom: 10px;
}

.section__list-item:last-of-type {
  margin-bottom: 0;
}

.left ,
.right {
  vertical-align: top;
  display: inline-block;
}

.left {
  width: 60%;    
}
  
.right {
  align-items: right;
  width: 39%;    
}

.name {
  font-weight: bold;
}
  
.skills__item {
  margin-bottom: 10px;  
}

.skills__item .right input{
  display: none;
}

.skills__item .right label{
  display: inline-block;  
  width: 20px;
  height: 20px;
  background: #C3DEF3;
  border-radius: 20px;
  margin-right: 3px;
}

.skills__item .right input:checked + label {
  background: #79A9CE;
}

li::marker {
  color: #54AFE4;
}

.rodo{
  margin-top: 100px;
  color: #999;
  font-weight: 300;
  font-size: 12px;
  line-height: 20px;
}
</style>
</head> 
<div class="container">

  <div class="header">

    <div class="buttons">
      <button class="style_1" onclick="changeXsl('CV_styl_1.xsl', 0);">Programista</button>
      <button class="style_2" onclick="changeXsl('CV_styl_2.xsl', 0);">Antropolog sądowy</button>
    </div>

    <div class="photo">
      <img src="photo.jpg"></img>
    </div>

    <div class="full-name">
      <span class="first-name"><xsl:value-of select="//cv/me/@first-name"/></span> 
      <span class="last-name"><xsl:value-of select="//cv/me/@last-name"/></span>
    </div>
    <div class="contact-info">
      <span class="email">Email: </span>
      <span class="email-val">
        <a href="mailto:krystian.pogorzelski@poczta.onet.pl"><xsl:value-of select="//cv/me/@email"/></a>
      </span>
      <span class="separator"></span>
      <span class="phone">Telefon: </span>
      <span class="phone-val"><xsl:value-of select="//cv/me/@telephone"/></span>
    </div>
    <div class="contact-info">
      <span class="linkedin">Linkedin: </span>
      <span class="linkedin-val"><a href="https://www.linkedin.com/in/krystian-pogorzelski-46340a313/"><xsl:value-of select="//cv/me/@linkedin"/></a>
      </span>
      <span class="separator"></span>
      <span class="github">Github: </span>
      <span class="github-val">
        <a href="https://github.com/KrystianPog"><xsl:value-of select="//cv/me/@github"/></a>
      </span>
    </div>
    <div class="contact-info">
      <span class="place">Miejscowość: </span>
      <span class="place-val"><xsl:value-of select="//cv/me/@address"/></span>
    </div>
  </div>

   <div class="details">
    <div class="section">
      <div class="section__title">O mnie</div>
      <span class="desc">
        <xsl:copy-of select="//cv/about/programing"/>
      </span>
    </div>

    <div class="section">
      <div class="section__title">Edukacja</div>
      <div class="section__list">
        <div class="section__list-item">
          <div class="left">
            <div class="duration"><xsl:value-of select="//cv/studies/programing/PWR/@time"/></div>
          </div>
          <div class="right">
            <div class="name">
              <ul>
                <li><xsl:value-of select="//cv/studies/programing/PWR/@where"/></li>
              </ul>
            </div>
            <div class="desc"><xsl:value-of select="//cv/studies/programing/PWR/@what"/></div>
          </div>
        </div>
        <div class="section__list-item">
          <div class="left">
            <div class="duration"><xsl:value-of select="//cv/studies/programing/HS/@time"/></div>
          </div>
          <div class="right">
            <div class="name">
              <ul>
                <li><xsl:value-of select="//cv/studies/programing/HS/@where"/></li>
              </ul>
            </div>
            <div class="desc"><xsl:value-of select="//cv/studies/programing/HS/@what"/></div>
          </div>
        </div>
      </div>
    </div>

    <div class="section">
      <div class="section__title">Umiejętności</div>
      <div class="section__list">
        <div class="section__list-item">
          <div class="left">
            <div class="name">Języki</div>
          </div>
          <div class="right">
            <div class="desc">
              <ul>
                <li><xsl:value-of select="//cv/skills/programing/@languages"/></li>
              </ul>
            </div>
          </div>
        </div>
        <div class="section__list-item">
          <div class="left">
            <div class="name">Programowanie</div>
          </div>
          <div class="right">
            <div class="desc">
              <ul>
                <li><xsl:value-of select="//cv/skills/programing/@programing"/></li>
              </ul>
            </div>
          </div>
        </div>
        <div class="section__list-item">
          <div class="left">
            <div class="name">Bazy danych</div>
          </div>
          <div class="right">
            <div class="desc">
              <ul>
                <li><xsl:value-of select="//cv/skills/programing/@databases"/></li>
              </ul>
            </div>
          </div>
        </div>
        <div class="section__list-item">
          <div class="left">
            <div class="name">Inne</div>
          </div>
          <div class="right">
            <div class="desc">
              <ul>
                <li><xsl:value-of select="//cv/skills/programing/@other"/></li>
              </ul>
            </div>
          </div>
        </div>
      </div>
  </div>

  <div class="section">
    <div class="section__title"> Osiągnięcia i Aktywność</div>
    <div class="section__list">
      <div class="section__list-item">
        <div class="left">
          <div class="duration"><xsl:value-of select="//cv/achivements/programing/first/@time"/></div>
        </div>
        <div class="right">
          <div class="desc">
            <ul>
              <li><xsl:value-of select="//cv/achivements/programing/first/@what"/></li>
            </ul>
          </div>
        </div>
      </div>
      <div class="section__list-item">
        <div class="left">
          <div class="duration"><xsl:value-of select="//cv/achivements/programing/second/@time"/></div>
        </div>
        <div class="right">
          <div class="desc">
            <ul>
              <li><xsl:value-of select="//cv/achivements/programing/second/@what"/></li>
            </ul> 
          </div>
        </div>
      </div>
    </div>
  </div>

     <div class="section">
      <div class="section__title">
        Zainteresowania
        </div>
        <div class="section__list">
          <div class="section__list-item">
            <xsl:copy-of select="//cv/intrests"/>
          </div>
        </div>
      </div>
   </div>

     <div class="rodo">
      <div class="section"><xsl:copy-of select="//cv/rodo"/></div>
     </div>
</div>
</html>

</xsl:template>
</xsl:stylesheet>
