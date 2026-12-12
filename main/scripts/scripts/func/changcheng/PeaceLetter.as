package func.changcheng
{
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class PeaceLetter extends CommonWindow
   {
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_txtDesc:TextField;
      
      private var m_btnFly:SimpleButton;
      
      private var m_btnRefresh:SimpleButton;
      
      private var m_data:Object;
      
      private var m_quality:int;
      
      private var m_position:int;
      
      private var rewardIdList:Array;
      
      public function PeaceLetter()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_grid1 = new F_absGrid(0,m_mainView["fla_mcGrid1"]);
         m_grid2 = new F_absGrid(0,m_mainView["fla_mcGrid2"]);
         m_txtDesc = m_mainView["fla_txtLetter"];
         m_txtDesc.text = "";
         m_btnFly = m_mainView["fla_btnFly"];
         m_btnFly.addEventListener("click",onFly);
         m_btnRefresh = m_mainView["fla_btnRefresh"];
         m_btnRefresh.addEventListener("click",onRefresh);
      }
      
      private function onFly(param1:MouseEvent) : void
      {
         ChangChengSend.requestLetter(2,m_position);
      }
      
      private function onRefresh(param1:MouseEvent) : void
      {
         ChangChengControl.getInstance().randomId();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_data = ChangChengControl.getInstance().getLetterRewardById(m_quality);
         m_txtDesc.htmlText = "&nbsp;&nbsp;" + ChangChengControl.getInstance()._new;
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data);
         var _loc1_:PropBaseData = rewardIdList[0];
         m_grid1.addOrUpdateIcon(_loc1_);
         var _loc2_:PropBaseData = rewardIdList[1];
         m_grid2.addOrUpdateIcon(_loc2_);
      }
      
      public function setData(param1:int, param2:int) : void
      {
         m_quality = param1;
         m_position = param2;
         ChangChengControl.getInstance().randomId();
         this.update();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChangChengPanel";
         mainViewClass = "SJ_CHANGCHENG_Letter";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

