package newFunc.newPlayerSave2
{
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import newFunc.newPlayerSave.NewPlayerSaveSend;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   
   public class NPSRewardItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_mcProgress:MovieClip;
      
      private var m_txtPro:TextField;
      
      private var m_mcFinish:MovieClip;
      
      private var m_mcState:MovieClip;
      
      private var m_mcRedPoint:MovieClip;
      
      private var m_data:Object;
      
      private var m_pro:int = 0;
      
      public function NPSRewardItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_gridVec = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_mcGrid" + (_loc1_ + 1)]));
            _loc1_++;
         }
         m_mcProgress = m_content["fla_mcProgress"];
         m_txtPro = m_mcProgress["fla_txtProgress"];
         m_mcFinish = m_content["fla_mcHasGet"];
         m_mcFinish.visible = false;
         m_mcState = m_content["fla_mcState"];
         m_mcState.gotoAndStop(1);
         m_content.addEventListener("click",onGet);
         m_mcRedPoint = m_content["fla_mcRedPoint"];
         m_mcRedPoint.visible = false;
      }
      
      private function onGet(param1:MouseEvent) : void
      {
         NewPlayerSaveSend.requestReward(3,int(m_data["Cond"]));
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc5_:PropBaseData = null;
         var _loc4_:int = 0;
         m_pro = NewPlayerSaveControl.getInstance().m_progressCount;
         m_data = NewPlayerSaveControl.getInstance().getRewardCFG3(18 + m_index);
         var _loc2_:Array = CommonUtils.readRewardArrFromXML(m_data["RewardList"]);
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc5_ = _loc2_[_loc3_];
            m_gridVec[_loc3_].addOrUpdateIcon(_loc5_);
            _loc3_++;
         }
         m_txtPro.text = "任务进度:" + m_pro + "/" + m_data["Cond"];
         if(m_pro >= int(m_data["Cond"]))
         {
            m_mcState.gotoAndStop(2);
            m_mcRedPoint.visible = true;
         }
         else
         {
            m_mcState.gotoAndStop(1);
            m_mcRedPoint.visible = false;
         }
         m_mcFinish.visible = false;
         m_mcProgress.visible = true;
         var _loc1_:Array = NewPlayerSaveControl.getInstance().proRewardArr;
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            if(_loc1_[_loc4_] == int(m_data["Cond"]))
            {
               m_mcState.gotoAndStop(1);
               m_mcFinish.visible = true;
               m_mcRedPoint.visible = false;
               m_mcProgress.visible = false;
            }
            _loc4_++;
         }
      }
   }
}

