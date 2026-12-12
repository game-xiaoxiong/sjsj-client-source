package func.dragonGame
{
   import cfg.Global;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class DragonGameItem extends Sprite
   {
      
      private var m_bitMap:Bitmap;
      
      private var m_mcBombon:MovieClip;
      
      private var m_bIsShow:Boolean;
      
      private var m_iType:int;
      
      public function DragonGameItem()
      {
         super();
         m_bitMap = new Bitmap();
         this.addChild(m_bitMap);
      }
      
      public function updateItem(param1:int) : void
      {
         var _loc4_:BitmapData = null;
         m_bIsShow = true;
         if(m_mcBombon != null)
         {
            if(m_mcBombon.parent)
            {
               this.removeChild(m_mcBombon);
            }
            m_mcBombon.fla_mcFire.gotoAndStop(1);
         }
         if(m_bitMap != null)
         {
            m_bitMap.bitmapData = null;
         }
         var _loc3_:int = Math.random() * 100;
         var _loc2_:int = param1 / 10000;
         if(_loc3_ > DragonGameItemInfo.DragonGame_Meat + _loc2_)
         {
            _loc4_ = Global.g_ResourcesManager.getResForBitmap("DragonGame_BitMap_Meat");
            m_iType = DragonGameItemInfo.DragonGame_BitMap_Meat;
         }
         else if(_loc3_ > DragonGameItemInfo.DragonGame_BlueGift + _loc2_ * 2)
         {
            _loc4_ = Global.g_ResourcesManager.getResForBitmap("DragonGame_BitMap_BlueGift");
            m_iType = DragonGameItemInfo.DragonGame_BitMap_BlueGift;
         }
         else
         {
            if(m_mcBombon == null)
            {
               m_mcBombon = Global.g_ResourcesManager.getResForDisObj("DragonGame_BitMap_Bombon") as MovieClip;
            }
            m_mcBombon.fla_mcFire.gotoAndPlay(1);
            m_iType = DragonGameItemInfo.DragonGame_BitMap_Bombon;
         }
         if(_loc4_ == null)
         {
            this.addChild(m_mcBombon);
         }
         else
         {
            m_bitMap.bitmapData = _loc4_;
            this.width = _loc4_.width;
            this.height = _loc4_.height;
         }
         this.y = 0;
         this.x = Math.random() * 650 + 160;
      }
      
      public function updateItemPosition(param1:DragonObj, param2:int) : int
      {
         this.y += DragonGameItemInfo.Item_Drop_Speed + int(param2 / 10000);
         if(this.y > 500)
         {
            dispose();
            return 0;
         }
         var _loc3_:Boolean = param1.getHitArea().hitTestPoint(this.x + this.width / 2,this.y + this.height / 2,true);
         if(_loc3_)
         {
            dispose();
            return m_iType;
         }
         return 0;
      }
      
      private function hitTest(param1:Number, param2:Number) : Boolean
      {
         if(this.x < param1 || this.x > param1 + 280)
         {
            return false;
         }
         if(this.y < param2 || this.y > param2 + 160)
         {
            return false;
         }
         return true;
      }
      
      public function dispose() : void
      {
         if(m_bitMap != null)
         {
            m_bitMap.bitmapData = null;
         }
         if(this.parent != null)
         {
            this.parent.removeChild(this);
         }
         if(m_mcBombon != null)
         {
            if(m_mcBombon.parent)
            {
               this.removeChild(m_mcBombon);
            }
            m_mcBombon.fla_mcFire.gotoAndStop(1);
         }
         m_bIsShow = false;
      }
      
      public function isShow() : Boolean
      {
         return m_bIsShow;
      }
   }
}

