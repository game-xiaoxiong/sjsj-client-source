package ui.loading.base
{
   import control.load.ResetBitmap;
   import data.GameData;
   import flash.display.MovieClip;
   import utils.ColorTool;
   
   public class PKWarSoulItem
   {
      
      private var m_PrepareSoul:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_dead:MovieClip;
      
      private var m_slotId:int;
      
      private var m_content:MovieClip;
      
      public function PKWarSoulItem(param1:MovieClip, param2:int, param3:Boolean = true)
      {
         super();
         m_slotId = param2;
         m_soulAvatar = new ResetBitmap();
         m_PrepareSoul = param1["fla_mcPrepareSoul"] as MovieClip;
         m_PrepareSoul.addChild(m_soulAvatar);
         m_dead = param1["fla_mcDead"] as MovieClip;
         m_content = param1;
      }
      
      public function setGrey(param1:Boolean) : void
      {
         if(param1)
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            m_content.filters = null;
         }
      }
      
      public function setSoul(param1:int, param2:Boolean = false) : void
      {
         m_soulAvatar.getBitmapDataByStr(GameData.g_propList.getProp(param1).icon);
         if(m_dead)
         {
            m_dead.visible = param2;
            if(param2)
            {
               m_soulAvatar.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               m_soulAvatar.filters = null;
            }
         }
      }
   }
}

