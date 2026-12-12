package func.dragonBoat.typingGame
{
   import cfg.Global;
   import control.room.PK2SwitchServerControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.dragonboat.DragonBoatSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class DragonBoatStartPanel extends F_window
   {
      
      private var m_mcMovie:DragonBoatEndGameMovie;
      
      private var m_mcStart:MovieClip;
      
      private var m_btnStart:F_button;
      
      private var m_btnStart1:F_button;
      
      private var m_mcEnd:MovieClip;
      
      private var m_txtTime:F_label;
      
      private var m_txtEnd:F_label;
      
      private var m_btnGet:F_button;
      
      private var m_mcBoat:MovieClip;
      
      private var m_grids:Vector.<F_absGrid>;
      
      private var m_txtOpenTime:F_label;
      
      private var m_mcHasGetReward:MovieClip;
      
      private var isShow:Boolean = false;
      
      private var m_matchPanel:DragonBoatMatchPanel;
      
      private var m_autoMatch:Boolean;
      
      private var isOnClose:Boolean = false;
      
      public function DragonBoatStartPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["dragonboatUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_dragonboatUI_MainUI") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override public function hide() : void
      {
         if(!DragonBoatController.instance.isMatchSuccess)
         {
            PK2SwitchServerControl.getInstance().requestReturn();
         }
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         if(isOnClose)
         {
            m_mcMovie.visible(false);
            DragonBoatController.instance.onCloseStartPanel();
         }
         m_mcBoat.stop();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_mcMovie = new DragonBoatEndGameMovie(m_mainView["fla_mcMovie"]);
         m_mcStart = m_mainView["fla_mcStart"];
         m_btnStart = new F_button(m_mcStart["fla_btnStart"]);
         m_btnStart.addEventListener("click",onStart);
         m_mcStart.visible = false;
         m_btnStart.visible = false;
         m_mcEnd = m_mainView["fla_mcEnd"];
         m_mcEnd.visible = false;
         m_btnStart1 = new F_button(m_mcEnd["fla_btnStart"]);
         m_btnStart1.addEventListener("click",onStartContinue);
         m_txtTime = new F_label(m_mcEnd["fla_txtTime"]);
         m_txtTime.text = "";
         m_txtEnd = new F_label(m_mcEnd["fla_txtEnd"]);
         m_txtEnd.visible = false;
         m_btnGet = new F_button(m_mcEnd["fla_btnGetRrewad"]);
         m_btnGet.addEventListener("click",onGetRewerd);
         m_grids = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_grids.push(new F_absGrid(0,m_mcEnd["fla_mcGrid" + _loc1_]));
            _loc1_++;
         }
         m_mcBoat = m_mainView["fla_mcDrogonBoat"];
         m_mcBoat.stop();
         m_txtOpenTime = new F_label(m_mcStart["fla_txtTime0"]);
         m_txtOpenTime.text = DragonBoatController.instance.openTime();
         m_txtOpenTime.visible = false;
         m_mcHasGetReward = m_mcEnd["fla_mcGeted"];
         m_mcHasGetReward.visible = false;
         m_matchPanel = new DragonBoatMatchPanel(null,this);
         m_matchPanel.visible = false;
         m_matchPanel.x = 312;
         m_matchPanel.y = 166;
         addElement(m_mainView);
         m_mainView.addChild(m_matchPanel.content);
      }
      
      public function showStart() : void
      {
         this.m_btnStart.visible = true;
      }
      
      public function updateData() : void
      {
         var _loc11_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:String = null;
         var _loc4_:Array = null;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = null;
         var _loc10_:PropBaseData = null;
         var _loc6_:int = 0;
         if(m_mainView == null)
         {
            return;
         }
         isOnClose = false;
         var _loc5_:int = DragonBoatController.instance.iIndex;
         m_mcStart.visible = false;
         m_mcEnd.visible = false;
         m_mcHasGetReward.visible = false;
         if(_loc5_ == 0)
         {
            m_mcStart.visible = true;
         }
         else
         {
            this.m_btnStart1.visible = DragonBoatController.instance.count < DragonBoatController.MAX_COUNT;
            m_txtEnd.visible = true;
            m_mcEnd.visible = true;
            m_txtEnd.text = "剩余次数:" + (DragonBoatController.MAX_COUNT - DragonBoatController.instance.count) + "/" + DragonBoatController.MAX_COUNT;
            isOnClose = true;
            _loc11_ = DragonBoatController.instance.lastTime;
            _loc7_ = DragonBoatController.instance.iUserTime / 1000;
            if(_loc7_ > 0)
            {
               m_txtTime.text = "第 " + _loc11_ + " 名" + "（" + int(_loc7_ / 60) + "分" + int(_loc7_ % 60) + "秒）";
            }
            else
            {
               m_txtTime.text = "第 " + _loc11_ + " 名";
            }
            _loc3_ = Math.random() * 4;
            if(_loc11_ != 1)
            {
               _loc3_ += 4;
            }
            m_mcMovie.onShowMovie(_loc3_);
            m_mcMovie.visible(true);
            _loc1_ = DragonBoatController.instance.getRewardXMLStr(_loc11_,"RewardList");
            _loc4_ = _loc1_.split(/;/);
            _loc9_ = int(m_grids.length);
            _loc8_ = 0;
            while(_loc8_ < _loc9_)
            {
               if(_loc4_.length > _loc8_)
               {
                  m_grids[_loc8_].visible = true;
                  _loc2_ = _loc4_[_loc8_].split(/,/);
                  _loc10_ = GameData.g_propList.getProp(int(_loc2_[0]));
                  _loc10_.curHeapNum = int(_loc2_[1]);
                  m_grids[_loc8_].addOrUpdateIcon(_loc10_);
               }
               else
               {
                  m_grids[_loc8_].visible = false;
               }
               _loc8_++;
            }
            _loc6_ = DragonBoatController.instance.rewardState;
            if(_loc6_ == 0)
            {
               m_btnGet.enabled = true;
            }
            else
            {
               m_btnGet.enabled = false;
               m_mcHasGetReward.visible = true;
            }
         }
         m_mcBoat.play();
      }
      
      public function setStartEnable(param1:Boolean) : void
      {
         if(m_btnStart)
         {
            m_btnStart.enabled = param1;
         }
      }
      
      private function onStartContinue(param1:MouseEvent) : void
      {
         if(DragonBoatController.instance.rewardState == 0)
         {
            PromptControl.getInstance().autoDestroyText("当前有奖励未领取");
            return;
         }
         DragonBoatController.instance.startGame();
      }
      
      private function onStart(param1:MouseEvent) : void
      {
         DragonBoatController.instance.startGame();
      }
      
      public function startMatch() : void
      {
         m_matchPanel.visible = true;
         m_matchPanel.setMatchTime();
         m_matchPanel.startMatch();
      }
      
      public function matchSuccess(param1:Boolean = false) : void
      {
         m_matchPanel.close(param1);
      }
      
      private function onGetRewerd(param1:MouseEvent) : void
      {
         DragonBoatSend.requestGetReward();
         isShow = true;
      }
   }
}

