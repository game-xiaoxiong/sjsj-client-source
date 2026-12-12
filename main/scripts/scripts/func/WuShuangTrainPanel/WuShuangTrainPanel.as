package func.WuShuangTrainPanel
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import utils.CommonUtils;
   import wx.events.ItemClickEvent;
   
   public class WuShuangTrainPanel extends CommonWindow
   {
      
      private var m_currentPage:int;
      
      private var m_txtDesc:TextField;
      
      private var m_txtContent:TextField;
      
      private var m_btnTrain:SimpleButton;
      
      private var m_mcBg:MovieClip;
      
      private var m_icon:ResetBitmap;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnVec:Vector.<MovieClip>;
      
      private var m_resetBitMapVec:Vector.<ResetBitmap>;
      
      private var m_mcHad:MovieClip;
      
      private var filter:Array = [new GlowFilter(16750848,0.4,20,20,6,1,true)];
      
      private var m_soulId:int;
      
      private var m_list:Array;
      
      private var m_passId:int;
      
      public function WuShuangTrainPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ResetBitmap = null;
         super.abs_initChildrenName();
         m_currentPage = 1;
         m_txtDesc = m_mainView["fla_txtDesc"];
         m_txtDesc.text = "";
         m_txtContent = m_mainView["fla_txtContent"];
         m_txtContent.text = "";
         m_btnTrain = m_mainView["fla_btnTrain"];
         m_btnTrain.addEventListener("click",onTrain);
         m_mcBg = m_mainView["fla_mcBg"];
         m_icon = new ResetBitmap();
         m_mcBg.addChild(m_icon);
         m_gridVec = new Vector.<F_absGrid>();
         m_btnVec = new Vector.<MovieClip>();
         m_resetBitMapVec = new Vector.<ResetBitmap>();
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            if(_loc2_ < 3)
            {
               m_gridVec.push(new F_absGrid(0,m_mainView["fla_grid" + _loc2_]));
            }
            m_btnVec.push(m_mainView["fla_mcButton" + _loc2_]);
            m_btnVec[_loc2_].addEventListener("click",onClick);
            m_btnVec[_loc2_].addEventListener("mouseOver",onMouseOver);
            m_btnVec[_loc2_].addEventListener("mouseOut",onMouseOut);
            _loc1_ = new ResetBitmap();
            m_resetBitMapVec.push(_loc1_);
            m_btnVec[_loc2_].addChild(m_resetBitMapVec[_loc2_]);
            _loc2_++;
         }
         m_mcHad = m_mainView["fla_mcHad"];
         m_mcHad.visible = false;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(MovieClip(param1.currentTarget));
         m_btnVec[_loc2_].filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(MovieClip(param1.currentTarget));
         m_btnVec[_loc2_].filters = null;
         this.update();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(MovieClip(param1.currentTarget));
         this.m_currentPage = _loc2_ + 1;
         this.update();
      }
      
      private function onTrain(param1:MouseEvent) : void
      {
         var _loc2_:SoulSlotData = SoulModel.getInstance().curShowSoul;
         if(GameData.me.slotID == _loc2_.slotId && _loc2_.itemId == m_soulId)
         {
            WuShuangTrainSend.requestPass(m_passId);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("请先出战该武魂才可进行征战");
         }
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         var _loc7_:String = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc8_:Object = null;
         var _loc6_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc1_:Object = WuShuangTrainControl.getInstance().getPassDataBySoulId(m_soulId,m_currentPage);
         if(_loc1_ != null)
         {
            _loc7_ = _loc1_["BigImage"];
            m_icon.getBitmapDataByStr(_loc7_);
            m_list = CommonUtils.readRewardArrFromXML(_loc1_["Reward"]);
            m_passId = int(_loc1_["AdventureId"]);
            _loc3_ = _loc1_["Cond"];
            _loc4_ = _loc3_.split(",");
            m_txtDesc.text = _loc1_["CondDesc"];
            m_txtContent.text = _loc1_["Desc"];
         }
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc8_ = WuShuangTrainControl.getInstance().getPassDataBySoulId(m_soulId,_loc5_ + 1);
            if(_loc8_ != null)
            {
               m_resetBitMapVec[_loc5_].getBitmapDataByStr(_loc8_["SmallImage"]);
               m_btnVec[_loc5_].filters = null;
            }
            if(_loc5_ < 3)
            {
               if(m_list != null)
               {
                  m_gridVec[_loc5_].addOrUpdateIcon(m_list[_loc5_]);
               }
            }
            _loc5_++;
         }
         m_btnVec[m_currentPage - 1].filters = filter;
         m_mcHad.visible = false;
         var _loc2_:Array = WuShuangTrainControl.getInstance().m_passList;
         if(_loc2_.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               if(_loc2_[_loc6_][0] == m_passId)
               {
                  m_mcHad.visible = _loc2_[_loc6_][1] == 2;
               }
               _loc6_++;
            }
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SoulInfoPanel";
         mainViewClass = "SJ_ZhaoYun_WuShuang";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         m_icon.getBitmapDataByStr("empty");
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
      
      public function setData(param1:int) : void
      {
         m_soulId = param1;
         this.update();
      }
   }
}

