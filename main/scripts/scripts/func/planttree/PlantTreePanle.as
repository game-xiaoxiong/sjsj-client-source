package func.planttree
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.planttree.PlantTreeSend;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class PlantTreePanle extends F_window
   {
      
      private var m_btnGP:F_button;
      
      private var m_vecBtns:Vector.<SimpleButton>;
      
      private var m_txtGoldNum:F_label;
      
      private var m_vecMcs:Vector.<MovieClip>;
      
      public function PlantTreePanle(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["PlantTreeUI"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_PlantTreeUI_Main") as MovieClip;
         m_btnGP = new F_button(m_mainView["fla_btnGP"]);
         m_btnGP.addEventListener("click",onGP);
         m_txtGoldNum = new F_label(m_mainView["fla_txtGoldNum"]);
         m_txtGoldNum.text = "";
         m_vecBtns = new Vector.<SimpleButton>();
         m_vecMcs = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_vecBtns.push(m_mainView["fla_btnGet" + _loc1_]);
            m_vecBtns[_loc1_].addEventListener("click",onGetTree);
            m_vecMcs.push(m_mainView["fla_mcGetItem" + _loc1_]);
            _loc1_++;
         }
         super.createChildren();
         onUpdateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         onUpdateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function onGP(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onGetTree(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = PlantTreeData.instance.isCanGetTree();
         if(!_loc2_)
         {
            PromptControl.getInstance().autoDestroyText("请充值后再来领取哦");
            return;
         }
         switch(param1.currentTarget.name)
         {
            case "fla_btnGet0":
               PlantTreeSend.requestGetTree(1);
               break;
            case "fla_btnGet1":
               PlantTreeSend.requestGetTree(2);
               break;
            case "fla_btnGet2":
               PlantTreeSend.requestGetTree(3);
         }
      }
      
      public function onUpdateData() : void
      {
         var _loc1_:Boolean = false;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Boolean = false;
         if(m_txtGoldNum == null)
         {
            return;
         }
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_vecMcs[_loc4_].visible = true;
            m_vecBtns[_loc4_].visible = false;
            _loc4_++;
         }
         m_txtGoldNum.text = PlantTreeData.instance.iGold + "";
         var _loc5_:Array = PlantTreeData.instance.arrGetTreeTime;
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc1_ = PlantTreeData.instance.TreeIsGet(_loc4_ + 1);
            _loc2_ = PlantTreeData.instance.isCanTree(_loc4_ + 1);
            m_vecMcs[_loc4_].visible = _loc1_;
            m_vecBtns[_loc4_].visible = !_loc1_;
            if(_loc2_)
            {
               m_vecBtns[_loc4_].filters = null;
            }
            else
            {
               m_vecBtns[_loc4_].filters = F_button.FILTER_GREY_COLOR;
            }
            _loc4_++;
         }
      }
   }
}

