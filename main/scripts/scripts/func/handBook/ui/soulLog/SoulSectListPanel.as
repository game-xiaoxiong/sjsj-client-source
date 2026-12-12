package func.handBook.ui.soulLog
{
   import cfg.Global;
   import event.GameEvent;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import func.handBook.SoulSectGuideControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.StringUtil;
   
   public class SoulSectListPanel extends CommonWindow
   {
      
      private var m_btnPrePage:SimpleButton;
      
      private var m_btnNextPage:SimpleButton;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int = 0;
      
      private var m_pageSize:int = 7;
      
      private var m_soulVec:Vector.<SoulHeadItem>;
      
      private var m_sectVec:Vector.<SoulSectGrid>;
      
      private var m_btnHelp:SimpleButton;
      
      private var m_tip:F_itemTip;
      
      private var m_sectAttr:SectAttrList;
      
      private var m_list:Array;
      
      private var m_selectSect:Object;
      
      private var m_bitmapSect:Bitmap;
      
      private var m_bitmapSectTitle:Bitmap;
      
      private var m_mcSectInfo:MovieClip;
      
      private var m_txtSectLvl:F_label;
      
      public function SoulSectListPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         super.abs_initChildrenName();
         this.m_mainView.x = 30;
         this.m_soulVec = new Vector.<SoulHeadItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_soulVec.push(new SoulHeadItem(this.m_mainView["fla_mcSectItem"]["fla_mcSoulHead" + _loc1_],_loc1_));
            _loc1_++;
         }
         var _loc2_:MovieClip = m_mainView["fla_mcPage"];
         m_btnPrePage = _loc2_["fla_btnPrePage"];
         m_btnNextPage = _loc2_["fla_btnNextPage"];
         m_btnNextPage.addEventListener("click",onNextPage);
         m_btnPrePage.addEventListener("click",onPrePage);
         this.m_sectVec = new Vector.<SoulSectGrid>();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            this.m_sectVec.push(new SoulSectGrid(_loc2_["fla_mcSectItem" + _loc1_]));
            _loc1_++;
         }
         this.m_btnHelp = m_mainView["fla_btnHelp"] as SimpleButton;
         this.m_tip = new F_itemTip(m_btnHelp);
         this.m_tip.tipWidth = 320;
         m_tip.tipContent = HandBookModule.getInstance().getSoulSectTips();
         m_sectAttr = new SectAttrList(this.m_mainView["fla_mcSectAttr"]);
         m_mcSectInfo = this.m_mainView["fla_mcSectItem"]["fla_mcSectInfo"];
         m_txtSectLvl = new F_label(m_mcSectInfo["fla_txtSectLvl"]);
         m_txtSectLvl.text = "";
         m_bitmapSect = new Bitmap();
         m_bitmapSect.x = -36;
         m_bitmapSect.y = -60;
         m_mcSectInfo.addChildAt(m_bitmapSect,0);
         m_bitmapSectTitle = new Bitmap();
         m_bitmapSectTitle.x = -14;
         m_bitmapSectTitle.y = -30;
         m_mcSectInfo.addChildAt(m_bitmapSectTitle,1);
         if(SoulSectGuideControl.isInGuide)
         {
            Global.g_LocalEvents.addEventListener("Orbment_Guide_End",onGuideEnd);
            m_mainView.addEventListener("click",onClickPanel);
         }
      }
      
      private function onGuideEnd(param1:GameEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("Orbment_Guide_End",onGuideEnd);
         m_mainView.removeEventListener("click",onClickPanel);
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         if(param1)
         {
            param1.stopPropagation();
         }
         Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(this.m_curPage > 1)
         {
            this.m_curPage--;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(this.m_curPage < this.m_maxPage)
         {
            this.m_curPage++;
            refreshPage();
         }
      }
      
      public function refreshPage() : void
      {
         this.refreshView();
         this.m_btnNextPage.filters = null;
         this.m_btnPrePage.filters = null;
         if(this.m_curPage == 1)
         {
            this.m_btnPrePage.filters = ColorTool.FILTER_GREY_COLOR;
         }
         if(this.m_curPage == this.m_maxPage)
         {
            this.m_btnNextPage.filters = ColorTool.FILTER_GREY_COLOR;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HandBookPanel";
         mainViewClass = "Fla_SoulSectList_MC";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         this.m_curPage = 1;
         if(SoulSectGuideControl.isInGuide)
         {
            onClickPanel(null);
         }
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
      
      private function refreshView() : void
      {
         var _loc4_:SoulSectGrid = null;
         var _loc1_:Object = null;
         var _loc3_:int = 0;
         var _loc2_:int = (this.m_curPage - 1) * this.m_pageSize;
         _loc3_ = 0;
         while(_loc3_ < this.m_pageSize)
         {
            _loc4_ = this.m_sectVec[_loc3_];
            _loc1_ = m_list[_loc3_ + _loc2_];
            _loc4_.resetData(_loc1_);
            _loc3_++;
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         this.m_list = HandBookModule.getInstance().sectXmlList;
         if(this.m_mainView)
         {
            _loc1_ = int(m_list.length);
            this.m_maxPage = 0;
            if(_loc1_ % this.m_pageSize == 0)
            {
               this.m_maxPage = _loc1_ / this.m_pageSize;
            }
            else
            {
               this.m_maxPage = int(_loc1_ / this.m_pageSize) + 1;
            }
            if(this.m_maxPage == 0)
            {
               this.m_curPage = 1;
            }
            if(!this.m_selectSect)
            {
               this.m_selectSect = this.m_list[0];
            }
            selectSectData(this.m_selectSect);
            this.refreshPage();
         }
      }
      
      public function selectSectData(param1:Object) : void
      {
         var _loc2_:int = 0;
         this.m_selectSect = param1;
         var _loc3_:Array = StringUtil.extractStringToIntArray(param1["SoulList"]);
         _loc2_ = 0;
         while(_loc2_ < this.m_soulVec.length)
         {
            this.m_soulVec[_loc2_].resetData(_loc3_[_loc2_],int(param1["Id"]));
            _loc2_++;
         }
         var _loc4_:String = "SJ_Soul_Sect_low_" + param1["Id"];
         var _loc5_:int = HandBookModule.getInstance().getSoulSectLevel(int(param1["Id"]));
         if(_loc5_ == 4)
         {
            _loc4_ = "SJ_Soul_Sect_high_" + param1["Id"];
         }
         if(_loc5_ > 0)
         {
            m_bitmapSect.filters = null;
            m_bitmapSectTitle.filters = null;
            this.m_txtSectLvl.text = "Lv." + _loc5_;
         }
         else
         {
            m_bitmapSect.filters = ColorTool.FILTER_GREY_COLOR;
            m_bitmapSectTitle.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_txtSectLvl.text = "";
         }
         m_bitmapSect.bitmapData = Global.g_ResourcesManager.getResForBitmap(_loc4_);
         m_bitmapSectTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("SJ_Soul_Sect_Title_" + param1["Id"]);
         m_sectAttr.resetData(param1);
      }
      
      public function getSelectSectData() : Object
      {
         return this.m_selectSect;
      }
   }
}

