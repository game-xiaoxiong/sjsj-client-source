package func.driveYearBeast
{
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureGroup;
   import data.Adventure.AdventureModel;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   
   public class DriveYearBeastTreePanel
   {
      
      private var m_content:MovieClip;
      
      private var m_btnList:Array;
      
      private var m_grid:F_absGrid;
      
      private var m_btnReward:F_button;
      
      private var m_passArr:Array = [180011,180021,180031,180041,180051,180061];
      
      public function DriveYearBeastTreePanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initUI();
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_content.visible = param1;
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_grid = new F_absGrid(0,m_content["fla_grid"]);
         m_grid.addOrUpdateIconByPropId(22236);
         m_btnReward = new F_button(m_content["fla_btnReward"]);
         m_btnReward.addEventListener("click",onReward);
         m_btnList = [];
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_btnList.push(new F_button(m_content["fla_btnPass" + _loc1_]));
            m_btnList[_loc1_].addEventListener("click",onPass);
            _loc1_++;
         }
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         DriveYearBeastSend.requestBigReward(3);
      }
      
      private function onPass(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnList.indexOf(F_button(param1.currentTarget));
         if(AdventureMapContorl.getInstance().checkActivityDateOpen(m_passArr[_loc2_]))
         {
            DriveYearBeastControl.getInstance().onClose(null);
            AdventureMapContorl.getInstance().openToPass(m_passArr[_loc2_]);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("未开放");
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            m_btnList[_loc2_].addGrey(!AdventureMapContorl.getInstance().checkActivityDateOpen(m_passArr[_loc2_]));
            _loc2_++;
         }
         var _loc1_:AdventureData = AdventureModel.getInstance().getDataById(m_passArr[5]);
         var _loc3_:AdventureGroup = AdventureModel.getInstance().getGroupById(_loc1_.groupId);
         if(_loc3_.allPass)
         {
            m_btnReward.enabled = true;
         }
         else
         {
            m_btnReward.enabled = false;
         }
         if(DriveYearBeastControl.getInstance().m_treeReward)
         {
            m_btnReward.visible = false;
         }
         else
         {
            m_btnReward.visible = true;
         }
      }
   }
}

