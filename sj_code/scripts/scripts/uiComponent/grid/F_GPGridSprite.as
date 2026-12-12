package uiComponent.grid
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   
   public class F_GPGridSprite extends Sprite
   {
      
      private var m_GPSoulIcon:Bitmap;
      
      private var m_rankIcon:Bitmap;
      
      public function F_GPGridSprite()
      {
         super();
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this.init();
      }
      
      private function init() : void
      {
         this.createGPIcon();
         this.createRankIcon();
      }
      
      private function createGPIcon() : void
      {
         if(!this.m_GPSoulIcon)
         {
            this.m_GPSoulIcon = new Bitmap();
         }
         if(!this.m_GPSoulIcon.bitmapData)
         {
            this.m_GPSoulIcon.bitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap("interface1_HunterSoul_GP");
         }
         this.m_GPSoulIcon.x = 140 - this.m_GPSoulIcon.width;
         this.m_GPSoulIcon.y = 144 - this.m_GPSoulIcon.height;
         this.addChild(this.m_GPSoulIcon);
      }
      
      private function createRankIcon() : void
      {
         if(!this.m_rankIcon)
         {
            this.m_rankIcon = new Bitmap();
         }
         if(!this.m_rankIcon.bitmapData)
         {
            this.m_rankIcon.bitmapData = Global.g_ResourcesManager.namespace1::getResForBitmap("interface1_Rank_Png");
         }
         this.m_rankIcon.x = 140 - this.m_rankIcon.width;
         this.m_rankIcon.y = this.m_GPSoulIcon.y - this.m_rankIcon.height - 5;
         this.addChild(this.m_rankIcon);
      }
      
      public function set isShowRank(param1:Boolean) : void
      {
         if(!param1)
         {
            if(Boolean(this.m_rankIcon))
            {
               if(Boolean(this.m_rankIcon.parent))
               {
                  this.m_rankIcon.parent.removeChild(this.m_rankIcon);
               }
               this.m_rankIcon.visible = false;
               this.m_rankIcon = null;
            }
         }
         else
         {
            this.createRankIcon();
         }
      }
   }
}

namespace namespace1 = "control.load:IBitmapDataHolder";
