// Draws <span class="qr" data-label="text"> and <div class="qr"><pre>text</pre></div>
// as SVG. Black on white in every theme, with the 4 modules of white space
// around it that scanners need. A page with both kinds runs this twice.
(function(){
  var NS="http://www.w3.org/2000/svg",MARGIN=4;
  qrcode.stringToBytes=qrcode.stringToBytesFuncs["UTF-8"];

  function draw(text){
    var qr=qrcode(0,"M"),d=""; // 0: the smallest size the text fits in
    qr.addData(text);qr.make();
    var n=qr.getModuleCount(),size=n+2*MARGIN;
    for(var y=0;y<n;y++)for(var x=0;x<n;x++)if(qr.isDark(y,x))d+="M"+(x+MARGIN)+" "+(y+MARGIN)+"h1v1h-1z";
    function el(name,attrs){var e=document.createElementNS(NS,name);for(var k in attrs)e.setAttribute(k,attrs[k]);return e}
    var svg=el("svg",{viewBox:"0 0 "+size+" "+size,role:"img","aria-label":"QR code: "+text,"shape-rendering":"crispEdges"});
    svg.append(el("rect",{width:size,height:size,fill:"#fff"}),el("path",{d:d,fill:"#000"}));
    return svg;
  }

  document.querySelectorAll("span.qr[data-label],div.qr>pre").forEach(function(e){
    var fence=e.tagName==="PRE",text=(fence?e.textContent:e.dataset.label).trim(),out;
    try{
      if(!text)throw new Error("empty");
      out=draw(text);
    }catch(err){ // shown on the page, so the author sees it
      out=document.createElement("span");out.className="qr-bad";
      out.textContent=text?"This text is too long for a QR code.":"This QR code has no text.";
    }
    if(fence)e.replaceWith(out);else{e.removeAttribute("data-label");e.append(out)}
  });
})();
