package func.kingdom.ui
{
   import control.gp.GPControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.PlayerData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import uiComponent.text.F_playerName;
   import utils.ColorTool;
   import utils.SWFUtils;
   
   public class KingdomTitle
   {
      
      private var m_content:MovieClip;
      
      private var m_GPIcon:ResetBitmap;
      
      private var m_playerName:F_playerName;
      
      private var m_btnBackGround:SimpleButton;
      
      public function KingdomTitle(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_playerName = new F_playerName(m_content["fla_textName"] as TextField);
         m_playerName.showFrame = false;
         m_GPIcon = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcGPIconHolder"],m_GPIcon);
         m_btnBackGround = m_content["fla_btnBackGround"];
         m_btnBackGround.addEventListener("click",onOpenBackGround);
      }
      
      public function onOpenBackGround(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().openBackGroundPanel();
      }
      
      public function get playerName() : F_playerName
      {
         return m_playerName;
      }
      
      public function set playerName(param1:F_playerName) : void
      {
         m_playerName = param1;
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      public function set alpha(param1:Number) : void
      {
         this.m_content.alpha = param1;
      }
      
      public function update(param1:PlayerData) : void
      {
         if(param1)
         {
            m_playerName.update(param1);
            m_GPIcon.getBitmapDataByStr(GPControl.getInstance().getGPIcon(param1.vipLevel));
            if(param1.vipLevel == 0 && param1.vipStatus == 0)
            {
               m_GPIcon.visible = false;
            }
            else
            {
               m_GPIcon.visible = true;
               if(param1.IAmGP)
               {
                  m_GPIcon.filters = null;
               }
               else
               {
                  m_GPIcon.filters = ColorTool.FILTER_GREY_COLOR;
               }
            }
            if(param1.id != GameData.g_id)
            {
               m_btnBackGround.visible = false;
            }
            else
            {
               m_btnBackGround.visible = true;
            }
         }
      }
   }
}

