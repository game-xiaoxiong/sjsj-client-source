package debuge
{
   import cfg.Global;
   import control.MessageControl;
   import data.GameData;
   import data.MonsterData;
   import data.PlayerData;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.base.XyTextButton;
   import ui.base.XyTextInput;
   import ui.base.XyTitleWindow;
   import wx.component.Label;
   
   public class DebugeView extends XyTitleWindow
   {
      
      private var m_playerX_tf:XyTextInput;
      
      private var m_playerY_tf:XyTextInput;
      
      private var m_palyerH_tf:XyTextInput;
      
      private var m_moveSpeed_tf:Label;
      
      private var m_PlayerNum_tf:Label;
      
      private var m_addPlayer_bt:XyTextButton;
      
      private var m_moveSpeed_bt:XyTextButton;
      
      private var m_refurbish_bt:XyTextButton;
      
      private var m_addEnemy_bt:XyTextButton;
      
      private var m_clearLine_bt:XyTextButton;
      
      public function DebugeView()
      {
         super();
         this.init();
      }
      
      override protected function measure() : void
      {
         measuredWidth = 300;
         measuredHeight = 300;
      }
      
      private function init() : void
      {
         this.m_playerX_tf = new XyTextInput();
         this.m_playerX_tf.fontColor = 16777215;
         this.m_playerX_tf.setActualSize(70,20);
         this.m_playerX_tf.x = 20;
         this.m_playerX_tf.y = 20;
         this.m_playerX_tf.addEventListener("change",this.changePos);
         this.addChild(this.m_playerX_tf);
         this.m_playerY_tf = new XyTextInput();
         this.m_playerY_tf.fontColor = 16777215;
         this.m_playerY_tf.setActualSize(70,20);
         this.m_playerY_tf.x = this.m_playerX_tf.x + this.m_playerX_tf.width + 10;
         this.m_playerY_tf.y = 20;
         this.m_playerY_tf.addEventListener("change",this.changePos);
         this.addChild(this.m_playerY_tf);
         this.m_palyerH_tf = new XyTextInput();
         this.m_palyerH_tf.fontColor = 16777215;
         this.m_palyerH_tf.setActualSize(70,20);
         this.m_palyerH_tf.x = this.m_playerY_tf.x + this.m_playerY_tf.width + 10;
         this.m_palyerH_tf.y = 20;
         this.m_palyerH_tf.addEventListener("change",this.changePos);
         this.addChild(this.m_palyerH_tf);
         this.m_PlayerNum_tf = new Label();
         this.m_PlayerNum_tf.setActualSize(250,20);
         this.m_PlayerNum_tf.y = this.m_palyerH_tf.y + this.m_palyerH_tf.height + 10;
         this.m_PlayerNum_tf.x = 20;
         this.addChild(this.m_PlayerNum_tf);
         this.m_moveSpeed_tf = new Label();
         this.m_moveSpeed_tf.setActualSize(70,20);
         this.m_moveSpeed_tf.x = 20;
         this.m_moveSpeed_tf.y = this.m_PlayerNum_tf.y + 30;
         this.addChild(this.m_moveSpeed_tf);
         this.formatData();
         this.m_moveSpeed_bt = new XyTextButton();
         this.m_moveSpeed_bt.labelText = "改变速度";
         this.m_moveSpeed_bt.y = this.m_moveSpeed_tf.y;
         this.m_moveSpeed_bt.x = this.m_moveSpeed_tf.x + 80;
         this.m_moveSpeed_bt.addEventListener("click",this.changSpeed);
         this.addChild(this.m_moveSpeed_bt);
         this.m_addPlayer_bt = new XyTextButton();
         this.m_moveSpeed_bt.labelText = "添加虚拟玩家";
         this.m_addPlayer_bt.y = this.m_moveSpeed_bt.y + 40;
         this.m_addPlayer_bt.x = 20;
         this.m_addPlayer_bt.addEventListener("click",this.addPlayer);
         this.addChild(this.m_addPlayer_bt);
         this.m_refurbish_bt = new XyTextButton();
         this.m_moveSpeed_bt.labelText = "刷新";
         this.m_refurbish_bt.y = this.m_addPlayer_bt.y + this.m_addPlayer_bt.height + 10;
         this.m_refurbish_bt.x = 20;
         this.m_refurbish_bt.addEventListener("click",this.refurbish);
         this.addChild(this.m_refurbish_bt);
         this.m_addEnemy_bt = new XyTextButton();
         this.m_moveSpeed_bt.labelText = "添加虚拟怪物";
         this.m_addEnemy_bt.y = this.m_addPlayer_bt.y;
         this.m_addEnemy_bt.x = 120;
         this.m_addEnemy_bt.addEventListener("click",this.addEnemy);
         this.addChild(this.m_addEnemy_bt);
         this.m_clearLine_bt = new XyTextButton();
         this.m_moveSpeed_bt.labelText = "怪物行走线开关";
         this.m_clearLine_bt.y = this.m_refurbish_bt.y + this.m_refurbish_bt.height + 10;
         this.m_clearLine_bt.x = 20;
         this.m_clearLine_bt.addEventListener("click",this.clearLine);
         this.addChild(this.m_clearLine_bt);
      }
      
      private function changSpeed(param1:MouseEvent) : void
      {
         if(GameData.me)
         {
            MessageControl.getInstance().sendMeMoveCMD();
         }
      }
      
      private function formatData() : void
      {
         if(GameData.me)
         {
            this.m_playerX_tf.text = (GameData.me.x >> 0).toString();
            this.m_playerY_tf.text = (GameData.me.y >> 0).toString();
            this.m_palyerH_tf.text = (GameData.me.h >> 0).toString();
         }
      }
      
      private function changePos(param1:Event) : void
      {
         if(GameData.me)
         {
            GameData.me.x = Number(this.m_playerX_tf.text);
            GameData.me.y = Number(this.m_playerY_tf.text);
            GameData.me.h = Number(this.m_palyerH_tf.text);
            Global.g_hasMoveMeByTween = true;
         }
      }
      
      private function addPlayer(param1:MouseEvent) : void
      {
         var _loc2_:PlayerData = new PlayerData();
         _loc2_.id = DebugeManage.g_testPlayerNum + 100000;
         _loc2_.x = Math.random() * 2800;
         _loc2_.y = Math.random() * 300 + 300;
         _loc2_.name = "测试人物" + DebugeManage.g_testPlayerNum;
         _loc2_.dir = 0;
         _loc2_.actID = 1;
         _loc2_.panelDir = 1;
         _loc2_.classID = Math.random() * 2 > 1 ? 1 : 2;
         _loc2_.speedX = GameData.me.speedX;
         _loc2_.speedY = GameData.me.speedY;
         _loc2_.bTest = true;
         DebugeManage.g_testPlayerNum++;
      }
      
      private function addEnemy(param1:MouseEvent) : void
      {
         var _loc2_:MonsterData = new MonsterData();
         _loc2_.id = DebugeManage.g_testEnemyNum + 200000;
         _loc2_.x = Math.random() * 2800;
         _loc2_.y = Math.random() * 300 + 300;
         _loc2_.name = "测试怪物" + DebugeManage.g_testEnemyNum;
         _loc2_.dir = 0;
         _loc2_.actID = 0;
         _loc2_.panelDir = 1;
         _loc2_.classID = 1;
         _loc2_.speedX = GameData.me.speedX;
         _loc2_.speedY = GameData.me.speedY;
         _loc2_.bTest = true;
         DebugeManage.g_testEnemyNum++;
      }
      
      public function close() : void
      {
         this.windowClose();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
      }
      
      private function refurbish(param1:MouseEvent) : void
      {
         this.formatData();
      }
      
      private function clearLine(param1:MouseEvent) : void
      {
         if(DebugeLine.s_DebugeLineShow)
         {
            DebugeLine.clearLine();
            DebugeLine.s_DebugeLineShow = false;
         }
         else
         {
            DebugeLine.s_DebugeLineShow = true;
         }
      }
   }
}

