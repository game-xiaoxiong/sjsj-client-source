package func.chuochuowo.newChuoChuo.ui
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   
   public class HeadHolderItem
   {
      
      private var m_bitmap:ResetBitmap;
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_holder:MovieClip;
      
      private var m_currentAvatarId:int;
      
      private var m_currentBitmap:ResetBitmap = null;
      
      private var m_isClear:Boolean = true;
      
      private var m_isItem:Boolean;
      
      private var m_glowFilter:GlowFilter;
      
      public function HeadHolderItem(param1:MovieClip, param2:int)
      {
         super();
         m_index = param2;
         m_content = param1;
         initName();
         m_glowFilter = new GlowFilter(16711935,1,10,10);
      }
      
      public function get isClear() : Boolean
      {
         return m_isClear;
      }
      
      private function initName() : void
      {
         this.m_holder = m_content["fla_iconHolder"] as MovieClip;
      }
      
      public function addBitmap(param1:int, param2:int = 0) : void
      {
         if(param1 == 1)
         {
            m_holder.filters = [m_glowFilter];
         }
         else
         {
            m_holder.filters = [];
         }
         m_currentAvatarId = param1;
         m_isItem = false;
         if(param2 > 0)
         {
            m_currentBitmap = ChuoChuoWoModule.getInstance().getResetItemBitmap(param2);
            m_currentAvatarId = param2;
            m_isItem = true;
            ChuoChuoWoModule.getInstance().discountItem = param2;
         }
         else
         {
            m_currentBitmap = ChuoChuoWoModule.getInstance().getResetBitmap(m_currentAvatarId);
         }
         m_holder.addChild(m_currentBitmap);
         m_isClear = false;
         m_holder.buttonMode = true;
         m_holder.addEventListener("click",onClick);
      }
      
      public function clear() : void
      {
         if(m_currentBitmap && m_holder.contains(m_currentBitmap))
         {
            m_holder.removeChild(m_currentBitmap);
         }
         m_holder.buttonMode = false;
         m_holder.addEventListener("click",onClick);
         m_isClear = true;
      }
      
      public function onClear() : void
      {
         onClick(null);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(!m_isClear)
         {
            clear();
            if(!m_isItem)
            {
               _loc2_ = ChuoChuoWoModule.getInstance().getTempAvatarNum(m_currentAvatarId);
               ChuoChuoWoModule.getInstance().setTempAvatarNum(m_currentAvatarId,_loc2_ + 1);
            }
            else
            {
               ChuoChuoWoModule.getInstance().discountItem = 0;
               ChuoChuoWoModule.getInstance().updateExchangeBtn();
            }
         }
      }
      
      public function checkUseDiscount() : Boolean
      {
         return m_isItem;
      }
      
      public function getAvatarId() : int
      {
         if(m_isClear)
         {
            return -1;
         }
         return m_currentAvatarId;
      }
   }
}

