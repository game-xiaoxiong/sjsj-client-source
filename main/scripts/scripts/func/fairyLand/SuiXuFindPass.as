package func.fairyLand
{
   import control.load.ResetBitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.fireWork.FireWorkControl;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.ColorTool;
   import utils.CommonUtils;
   
   public class SuiXuFindPass extends CommonWindow
   {
      
      private var m_data:Object;
      
      private var rewardIdList:Array;
      
      private var m_btnGo:SimpleButton;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_hadVec:Vector.<MovieClip>;
      
      private var m_avatar:ResetBitmap;
      
      private var m_mcSoulHolder:MovieClip;
      
      private var m_list:Array;
      
      private var m_id:int;
      
      private var m_lockState:Boolean;
      
      private var m_previousLevel:Boolean;
      
      public function SuiXuFindPass()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_gridVec = new Vector.<F_absGrid>();
         m_hadVec = new Vector.<MovieClip>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc1_]));
            m_hadVec.push(m_mainView["fla_had" + _loc1_]);
            m_hadVec[_loc1_ - 1].visible = false;
            _loc1_++;
         }
         m_btnGo = m_mainView["fla_btnGo"];
         m_btnGo.addEventListener("click",onGo);
         m_avatar = new ResetBitmap();
         m_mcSoulHolder = m_mainView["fla_mcPosterHolder"] as MovieClip;
         m_mcSoulHolder.addChild(m_avatar);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         if(m_lockState)
         {
            PromptControl.getInstance().autoDestroyText("副本暂未开启");
         }
         else if(this.m_previousLevel)
         {
            FairyLandControl.getInstance().closePass();
            FairyLandControl.getInstance().closeXunXuFindPanel();
            FireWorkControl.getInstance().closeEnterPanel();
            AdventureMapContorl.getInstance().openToPass(int(m_data["AdventureId"]));
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("请先通关上一副本");
         }
      }
      
      public function setDate(param1:int, param2:Boolean) : void
      {
         m_id = param1;
         m_lockState = param2;
         m_data = FairyLandControl.getInstance().getAdventureDataById(param1);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            m_hadVec[_loc2_].visible = false;
            _loc2_++;
         }
         rewardIdList = CommonUtils.readRewardArrFromXML(m_data["Reward"]);
         m_gridVec[0].addOrUpdateIcon(rewardIdList[0]);
         m_gridVec[1].addOrUpdateIcon(rewardIdList[1]);
         m_gridVec[2].addOrUpdateIcon(rewardIdList[2]);
         m_list = FairyLandControl.getInstance().m_adventureList;
         if(m_list.length == 0)
         {
            return;
         }
         if(m_list[m_id - 1][1] == 1)
         {
            _loc1_ = 0;
            while(_loc1_ < 3)
            {
               m_hadVec[_loc1_].visible = true;
               _loc1_++;
            }
         }
         if(m_id > 1)
         {
            this.m_previousLevel = m_list[m_id - 2][1] == 1;
         }
         else
         {
            this.m_previousLevel = true;
         }
         m_avatar.getBitmapDataByStr(m_data["Pic"]);
         if(m_lockState)
         {
            m_btnGo.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else if(this.m_previousLevel)
         {
            m_btnGo.filters = null;
         }
         else
         {
            m_btnGo.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SuiXuFindPanel";
         mainViewClass = "SJ_SuiXuFind_Pass";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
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

