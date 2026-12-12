package func.handBook.ui.soulCollect
{
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.grid.F_absGridSoul;
   import utils.ColorTool;
   
   public class HandBookSoulSlot extends F_absGridSoul
   {
      
      private var m_hasTask:MovieClip;
      
      private var m_onShow:TextField;
      
      public function HandBookSoulSlot(param1:MovieClip)
      {
         super(param1,2,1);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         m_hasTask = m_grid["fla_mcHasTask"] as MovieClip;
         m_onShow = m_grid["fla_txtOnShow"] as TextField;
      }
      
      override public function update(param1:SoulSlotData) : void
      {
         var _loc2_:HandBookCollectData = null;
         super.update(param1);
         if(param1 is HandBookCollectData)
         {
            m_avatarHolder.mouseEnabled = true;
            _loc2_ = param1 as HandBookCollectData;
            this.enabled = _loc2_.ownSoul;
            if(_loc2_.ownSoul)
            {
               this.m_grid.filters = null;
            }
            else
            {
               this.m_grid.filters = ColorTool.FILTER_GREY_COLOR;
            }
            if(m_hasTask)
            {
               switch(_loc2_.collectStatus)
               {
                  case 0:
                     m_hasTask.visible = true;
                     break;
                  case 1:
                     m_hasTask.visible = false;
                     break;
                  case 2:
                     m_hasTask.visible = false;
               }
            }
         }
      }
      
      override public function clear() : void
      {
         super.clear();
         if(m_hasTask)
         {
            m_hasTask.visible = false;
         }
         if(m_onShow)
         {
            m_onShow.visible = false;
         }
         m_avatarHolder.mouseEnabled = false;
         this.enabled = false;
      }
      
      public function set onShow(param1:Boolean) : void
      {
         if(m_onShow)
         {
            m_onShow.visible = param1;
         }
      }
   }
}

