package func.kingdom.ui.seedChoose
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.FarmData;
   import func.kingdom.data.KingdomDataControl;
   import uiComponent.movieClip.F_itemType;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   
   public class SeedChooseItem
   {
      
      private var m_content:MovieClip;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_iconBitmap:ResetBitmap;
      
      private var m_mcInfo:MovieClip;
      
      private var m_textOutput:F_label;
      
      private var m_textSeedName:F_label;
      
      private var m_mcType:F_itemType;
      
      private var m_textTime:F_label;
      
      private var m_btnPutAll:SimpleButton;
      
      private var m_mcNotOpen:MovieClip;
      
      private var m_textOpenLevel:F_label;
      
      private var m_data:FarmData;
      
      public function SeedChooseItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_mcBackGround = m_content["fla_mcBackGround"] as MovieClip;
         m_iconBitmap = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcIconHolder"] as MovieClip,m_iconBitmap);
         m_mcInfo = m_content["fla_mcInfo"] as MovieClip;
         m_mcNotOpen = m_content["fla_mcNotOpen"] as MovieClip;
         m_textOpenLevel = new F_label(m_mcNotOpen["fla_textOpenLevel"]);
         m_textSeedName = new F_label(m_mcInfo["fla_textSeedName"] as TextField);
         m_textOutput = new F_label(m_mcInfo["fla_textOutput"]);
         m_mcType = new F_itemType(m_mcInfo["fla_mcType"]);
         m_textTime = new F_label(m_mcInfo["fla_textTime"]);
         m_btnPutAll = m_content["fla_btnPutAll"];
         m_btnPutAll.addEventListener("click",onClickPutAll);
         m_mcBackGround.buttonMode = true;
         m_mcBackGround.addEventListener("click",onClick);
      }
      
      protected function onClickPutAll(param1:MouseEvent) : void
      {
         if(!this.m_data)
         {
            return;
         }
         KingdomModule.getInstance().requestAddSeed(this.m_data.id,true);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(!this.m_data)
         {
            return;
         }
         KingdomModule.getInstance().requestAddSeed(this.m_data.id);
      }
      
      public function update(param1:int, param2:int) : void
      {
         m_data = KingdomDataControl.getInstance().getFarmDataByBuildingAndIndex(param1,param2 - 1);
         var _loc3_:int = KingdomDataControl.getInstance().getBuildingLevel(param1);
         if(!m_data)
         {
            m_btnPutAll.visible = false;
            m_mcInfo.visible = false;
            m_mcNotOpen.visible = false;
            this.m_mcBackGround.visible = false;
            this.m_iconBitmap.visible = false;
         }
         else if(m_data.level > _loc3_)
         {
            m_btnPutAll.visible = false;
            this.m_mcInfo.visible = false;
            this.m_mcNotOpen.visible = true;
            this.m_mcBackGround.visible = true;
            this.m_iconBitmap.visible = true;
            this.m_iconBitmap.getBitmapDataByStr(m_data.sourceImg);
            this.m_textOpenLevel.text = "需要" + KingdomDataControl.getBuildingName(param1) + "达到" + m_data.level + "级";
         }
         else
         {
            m_btnPutAll.visible = true;
            m_mcInfo.visible = true;
            this.m_mcNotOpen.visible = false;
            this.m_mcBackGround.visible = true;
            this.m_iconBitmap.visible = true;
            this.m_iconBitmap.getBitmapDataByStr(m_data.sourceImg);
            this.m_textSeedName.text = m_data.name;
            if(int(m_data.outputArr[33]) > 0)
            {
               m_mcType.setType(33);
               m_textOutput.text = "x" + int(m_data.outputArr[33]);
            }
            else if(int(m_data.outputArr[34]) > 0)
            {
               m_mcType.setType(34);
               m_textOutput.text = "x" + int(m_data.outputArr[34]);
            }
            else if(int(m_data.outputArr[30048]) > 0)
            {
               m_mcType.setType(30048);
               m_textOutput.text = "x" + int(m_data.outputArr[30048]);
            }
            m_textTime.text = m_data.timeString;
         }
      }
   }
}

