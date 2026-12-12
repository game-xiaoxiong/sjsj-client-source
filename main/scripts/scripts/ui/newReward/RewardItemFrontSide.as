package ui.newReward
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import ui.properties.TypeSetting;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class RewardItemFrontSide
   {
      
      private var m_content:MovieClip;
      
      private var m_iconGrid:F_absGrid;
      
      private var m_textIconName:F_label;
      
      private var m_textPlayerName:F_label;
      
      private var m_propBaseData:PropBaseData;
      
      public function RewardItemFrontSide(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_iconGrid = new F_absGrid(1,this.m_content["fla_mcItemFrame"]);
         m_textIconName = new F_label(m_content["fla_textIconName"] as TextField);
         m_textPlayerName = new F_label(m_content["fla_textPlayerName"] as TextField);
      }
      
      public function setData(param1:RewardItemData = null) : void
      {
         this.m_textPlayerName.text = param1._playerName;
         if(RewardControl.getInstance().showPlayerName)
         {
            this.m_textPlayerName.visible = true;
         }
         else
         {
            this.m_textPlayerName.visible = false;
         }
         this.addPropBaseData(param1._propData);
      }
      
      private function addPropBaseData(param1:PropBaseData) : void
      {
         if(!param1)
         {
            this.m_propBaseData = null;
            this.m_iconGrid.removeIcon();
            this.m_textIconName.htmlText = "<font color=\'#ff0000\'>空的！</font>";
            return;
         }
         this.m_propBaseData = param1;
         this.m_iconGrid.addOrUpdateIcon(this.m_propBaseData);
         this.m_textIconName.htmlText = TypeSetting.nameQuality(this.m_propBaseData.name,this.m_propBaseData.quality);
      }
   }
}

