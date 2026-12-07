"""Generate the original vector diagrams. Requires numpy and matplotlib."""
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt

OUT = Path(__file__).parent
TEAL, RUST, INK, GREY = "#126963", "#aa5135", "#172939", "#647f91"
plt.rcParams.update({"font.family":"DejaVu Sans","font.size":10,"text.color":INK,
                     "axes.labelcolor":INK,"axes.edgecolor":GREY,"svg.hashsalt":"math310-unit1"})
def save(fig,name):
    fig.savefig(OUT/f"{name}.svg",bbox_inches="tight",metadata={"Date":None})
    plt.close(fig)
def sphere(ax, radius=1):
    u=np.linspace(0,2*np.pi,85)
    for lat in np.linspace(-np.pi/2+.15,np.pi/2-.15,9):
        ax.plot(radius*np.cos(lat)*np.cos(u),radius*np.cos(lat)*np.sin(u),np.full_like(u,radius*np.sin(lat)),color=TEAL,lw=.8,alpha=.7)
    v=np.linspace(-np.pi/2,np.pi/2,80)
    for lon in np.linspace(0,2*np.pi,12,endpoint=False):
        ax.plot(radius*np.cos(v)*np.cos(lon),radius*np.cos(v)*np.sin(lon),radius*np.sin(v),color=GREY,lw=.7,alpha=.7)
    ax.set_box_aspect((1,1,1))
    ax.set_axis_off()
    ax.view_init(20,-45)
fig=plt.figure(figsize=(7,3))
sphere(fig.add_subplot(121,projection="3d"))
ax=fig.add_subplot(122)
for value in np.linspace(-1,1,9):
    ax.plot([-1,1],[value,value],color=TEAL,lw=.8)
    ax.plot([value,value],[-1,1],color=GREY,lw=.8)
ax.set_aspect("equal"); ax.axis("off")
save(fig,"cover")

fig,ax=plt.subplots(figsize=(6,2.9),layout="constrained")
for lat in [0,np.pi/3]:
    th=np.linspace(0,2*np.pi,200)
    rad=np.cos(lat)
    ax.plot(rad*np.cos(th),rad*np.sin(th),color=TEAL if lat==0 else RUST,lw=2,label="Equator" if lat==0 else "Latitude 60°")
ax.set_aspect("equal");ax.legend(frameon=False,loc="upper right");ax.set(xlabel="x",ylabel="y",xlim=(-1.3,1.8));ax.grid(alpha=.2)
save(fig,"latitude")

fig,axs=plt.subplots(1,2,figsize=(6,2.6),layout="constrained")
t=np.linspace(-np.pi+.04,np.pi-.04,200)
axs[0].plot(np.cos(t),np.sin(t),color=TEAL,lw=2)
axs[0].scatter([-1],[0],facecolors="white",edgecolors=RUST,s=60,zorder=4)
axs[0].annotate("Removed seam point",(-1,0),(-.9,.6),arrowprops={"arrowstyle":"->"},fontsize=9)
axs[0].set_aspect("equal");axs[0].axis("off");axs[0].set_title("A circle with one point removed")
axs[1].plot([-np.pi,np.pi],[0,0],color=TEAL,lw=2)
axs[1].scatter([-np.pi,np.pi],[0,0],facecolors="white",edgecolors=RUST,s=50,zorder=4)
axs[1].set(ylim=(-1,1),yticks=[],xticks=[-np.pi,0,np.pi],xticklabels=["−π","0","π"])
axs[1].set_title("An open coordinate interval")
for spine in ["left","top","right"]:axs[1].spines[spine].set_visible(False)
axs[1].spines["bottom"].set_position("zero")
save(fig,"circle-chart")

fig=plt.figure(figsize=(6,3))
ax=fig.add_subplot(121,projection="3d")
theta=np.linspace(0,2*np.pi,30);r=np.linspace(0,.999,15)
T,R=np.meshgrid(theta,r)
ax.plot_wireframe(R*np.cos(T),R*np.sin(T),np.sqrt(1-R**2),color=TEAL,lw=.55)
ax.view_init(24,-55);ax.set_box_aspect((1,1,.65));ax.set_axis_off();ax.set_title("Upper hemisphere")
ax=fig.add_subplot(122)
th=np.linspace(0,2*np.pi,160);ax.plot(np.cos(th),np.sin(th),"--",color=RUST)
for rad in [.25,.5,.75]:
    ax.plot(rad*np.cos(th),rad*np.sin(th),color=TEAL,alpha=.65)
ax.set_aspect("equal");ax.set(xlim=(-1.1,1.1),ylim=(-1.1,1.1),xlabel="u",ylabel="v");ax.set_title("Open unit disk")
save(fig,"hemisphere")

fig,ax=plt.subplots(figsize=(6,3.1),layout="constrained")
th=np.linspace(0,2*np.pi,240)
ax.plot(np.cos(th),np.sin(th),color=TEAL,lw=1.8)
north=np.array([0,1])
for angle in [-np.pi/3,0,np.pi/4]:
    p=np.array([np.cos(angle),np.sin(angle)])
    q=np.array([p[0]/(1-p[1]),0])
    ax.plot([north[0],q[0]],[north[1],q[1]],color=GREY,lw=1)
    ax.scatter(*p,color=RUST,s=20,zorder=4);ax.scatter(*q,color=INK,s=20,zorder=4)
ax.axhline(0,color=INK,lw=.8);ax.scatter(0,1,color=INK)
ax.annotate("N = (0, 1)",(0,1),(-1.25,1.2),arrowprops={"arrowstyle":"->"})
ax.text(1.3,-.25,"Projection plane (cross-section)",fontsize=9)
ax.set_aspect("equal");ax.set(xlim=(-1.5,2.8),ylim=(-1.2,1.5));ax.set_axis_off()
save(fig,"stereographic")

fig,ax=plt.subplots(figsize=(6,2.6),layout="constrained")
r=np.linspace(0,3,200)
ax.plot(r,2/(1+r*r),color=TEAL,lw=2)
ax.axhline(1,color=RUST,linestyle="--",label="Unit scale")
ax.set(xlabel="Map radius ρ",ylabel="Sphere length / map length",ylim=(0,2.15))
ax.grid(alpha=.2);ax.legend(frameon=False)
save(fig,"scale")

fig=plt.figure(figsize=(6,2.8))
ax=fig.add_subplot(121,projection="3d")
u=np.linspace(-np.pi+.1,np.pi-.1,55);v=np.linspace(-1,1,10)
U,V=np.meshgrid(u,v)
ax.plot_wireframe(np.cos(U),np.sin(U),V,color=TEAL,lw=.6)
ax.plot(np.cos(u),np.sin(u),.2*u,color=RUST,lw=2)
ax.view_init(22,-45);ax.set_box_aspect((1,1,1));ax.set_axis_off();ax.set_title("Cylinder with a seam removed")
ax=fig.add_subplot(122)
for x in np.linspace(-np.pi,np.pi,9):ax.plot([x,x],[-1,1],color=TEAL,lw=.6)
for y in np.linspace(-1,1,7):ax.plot([-np.pi,np.pi],[y,y],color=GREY,lw=.6)
ax.plot(u,.2*u,color=RUST,lw=2);ax.set(xlabel="u (arc length)",ylabel="v (height)");ax.set_title("Unrolled coordinates")
save(fig,"cylinder")

fig,axs=plt.subplots(1,2,figsize=(6,2.5),layout="constrained")
t=np.linspace(-1,1,400)
axs[0].plot(t,t**3,color=TEAL,label="Coordinate change x³")
axs[1].plot(t,np.cbrt(t),color=RUST,label="Inverse")
for ax in axs:
    ax.axhline(0,color=GREY,lw=.5);ax.axvline(0,color=GREY,lw=.5);ax.grid(alpha=.2);ax.legend(frameon=False,fontsize=9)
axs[0].set(xlabel="x",ylabel="u");axs[1].set(xlabel="u",ylabel="x")
save(fig,"cube")
