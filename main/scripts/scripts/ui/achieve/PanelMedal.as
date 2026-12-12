package ui.achieve
{
   import cfg.Global;
   import control.AchieveControl;
   import data.medal.MedalData;
   import data.medal.MedalItemData;
   import data.medal.MedalModel;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import ui.achieve.base.AchieveCheck;
   import ui.achieve.base.AchieveMedRender;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class PanelMedal extends F_displayPlugin
   {
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private var m_view:MovieClip;
      
      private var m_type0:F_button;
      
      private var m_type1:F_button;
      
      private var m_type2:F_button;
      
      private var m_type3:F_button;
      
      private var m_type4:F_button;
      
      private var m_type5:F_button;
      
      private var m_typeLabel0:F_label;
      
      private var m_typeLabel1:F_label;
      
      private var m_typeLabel2:F_label;
      
      private var m_typeLabel3:F_label;
      
      private var m_typeLabel4:F_label;
      
      private var m_typeLabel5:F_label;
      
      private var m_typeImg0:MovieClip;
      
      private var m_typeImg1:MovieClip;
      
      private var m_typeImg2:MovieClip;
      
      private var m_typeImg3:MovieClip;
      
      private var m_typeImg4:MovieClip;
      
      private var m_point:F_label;
      
      private var m_preT:F_button;
      
      private var m_nexT:F_button;
      
      private var m_check:F_button;
      
      private var m_medal:F_absGrid;
      
      private var m_pre:F_button;
      
      private var m_nex:F_button;
      
      private var m_now:F_label;
      
      private var m_item0:AchieveMedRender;
      
      private var m_item1:AchieveMedRender;
      
      private var m_item2:AchieveMedRender;
      
      private var m_item3:AchieveMedRender;
      
      private var m_item4:AchieveMedRender;
      
      private var m_items:Array;
      
      private var m_medList:Vector.<MedalData>;
      
      private var m_curMedList:Vector.<MedalData>;
      
      private var m_pointMedal:int;
      
      private var m_curMedalList:Vector.<MedalData>;
      
      private var m_typeArr:Array;
      
      private var m_typeArr2:Array;
      
      private var m_curIdx:int;
      
      private var m_curIdx2:int;
      
      private var m_curIdxItm:int;
      
      private var m_curIdxItm2:int;
      
      private var m_total:int;
      
      private var m_butt0:String = "fla_btnType0";
      
      private var m_butt1:String = "fla_btnType1";
      
      private var m_butt2:String = "fla_btnType2";
      
      private var m_butt3:String = "fla_btnType3";
      
      private var m_butt4:String = "fla_btnType4";
      
      private var m_butt5:String = "fla_btnType5";
      
      private var m_butts:Array;
      
      private var m_typesL:Array;
      
      private var m_typesI:Array;
      
      private var m_curType:int;
      
      private var m_preType:int;
      
      private var m_achieveCheck:AchieveCheck;
      
      private var m_Lighting:MovieClip;
      
      public function PanelMedal(param1:MovieClip)
      {
         super(param1);
         m_view = param1;
         m_curIdxItm = 0;
         m_curIdx = 0;
         m_curIdxItm2 = 0;
         m_curIdx2 = 0;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         m_type0 = new F_button(m_view["fla_btnType0"]);
         m_type1 = new F_button(m_view["fla_btnType1"]);
         m_type2 = new F_button(m_view["fla_btnType2"]);
         m_type3 = new F_button(m_view["fla_btnType3"]);
         m_type4 = new F_button(m_view["fla_btnType4"]);
         m_type5 = new F_button(m_view["fla_btnType5"]);
         m_point = new F_label(m_view["fla_textPoint"]);
         m_check = new F_button(m_view["fla_btnCheck"]);
         m_Lighting = m_view["fla_mcLighting"] as MovieClip;
         m_Lighting.stop();
         m_medal = new F_absGrid(1,m_view["fla_mcIcon"]);
         m_pre = new F_button(m_view["fla_btnPr"]);
         m_nex = new F_button(m_view["fla_btnNe"]);
         m_now = new F_label(m_view["fla_textNow"]);
         m_item0 = new AchieveMedRender(m_view["fla_mcRender0"]);
         m_item1 = new AchieveMedRender(m_view["fla_mcRender1"]);
         m_item2 = new AchieveMedRender(m_view["fla_mcRender2"]);
         m_item3 = new AchieveMedRender(m_view["fla_mcRender3"]);
         m_item4 = new AchieveMedRender(m_view["fla_mcRender4"]);
         m_typeLabel0 = new F_label(m_view["fla_textType0"]);
         m_typeLabel1 = new F_label(m_view["fla_textType1"]);
         m_typeLabel2 = new F_label(m_view["fla_textType2"]);
         m_typeLabel3 = new F_label(m_view["fla_textType3"]);
         m_typeLabel4 = new F_label(m_view["fla_textType4"]);
         m_typeLabel5 = new F_label(m_view["fla_textType5"]);
         m_typesL = [];
         m_typesI = [];
         m_typesL.push(m_typeLabel0,m_typeLabel1,m_typeLabel2,m_typeLabel3,m_typeLabel4,m_typeLabel5);
         m_typeImg0 = m_view["fla_mcType0"] as MovieClip;
         m_typeImg1 = m_view["fla_mcType1"] as MovieClip;
         m_typeImg2 = m_view["fla_mcType2"] as MovieClip;
         m_typeImg3 = m_view["fla_mcType3"] as MovieClip;
         m_typeImg4 = m_view["fla_mcType4"] as MovieClip;
         m_typesI.push(m_typeImg0,m_typeImg1,m_typeImg2,m_typeImg3,m_typeImg4);
         m_items = [];
         m_butts = [];
         m_items.push(m_item0,m_item1,m_item2,m_item3,m_item4);
         m_butts.push(m_butt0,m_butt1,m_butt2,m_butt3,m_butt4,m_butt5);
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_typesL[_loc1_].visible = false;
            _loc1_++;
         }
         m_typeArr2 = [];
         m_typeArr2.push(m_type0,m_type1,m_type2,m_type3,m_type4,m_type5);
         m_curMedalList = new Vector.<MedalData>();
         m_type0.selected = true;
         initListerner();
      }
      
      public function initMedal() : void
      {
         var _loc4_:int = 0;
         var _loc2_:* = null;
         var _loc1_:MedalItemData = null;
         var _loc3_:int = 0;
         _loc4_ = int(MedalModel.getInstance().getPoint1(int(m_point.text)));
         if(_loc4_ == 0)
         {
            _loc4_ = int(MedalModel.getInstance().getPoint1Top(int(m_point.text)));
            _loc3_ = 1;
         }
         _loc1_ = MedalModel.getInstance().getIcn1(_loc4_);
         _loc1_.nowPoint = int(m_point.text);
         _loc1_.nexPoint = MedalModel.getInstance().getPoint1Top(int(m_point.text)) - int(m_point.text);
         m_medal.addOrUpdateIcon(_loc1_);
         if(_loc3_ == 1)
         {
            m_medal.getGridIcon().filters = FILTER_GREY_COLOR;
         }
         else
         {
            m_medal.getGridIcon().filters = null;
         }
      }
      
      private function initListerner() : void
      {
         Global.g_LocalEvents.addEventListener("ACHIEVE_GET_REMAIN_MED",updateMedList);
         m_pre.addDisObjectEventListener("click",onPreHandler);
         m_nex.addDisObjectEventListener("click",onNexHandler);
         m_check.addDisObjectEventListener("click",onCheckHandler);
         m_type0.addDisObjectEventListener("click",onTypeHandler);
         m_type1.addDisObjectEventListener("click",onTypeHandler);
         m_type2.addDisObjectEventListener("click",onTypeHandler);
         m_type3.addDisObjectEventListener("click",onTypeHandler);
         m_type4.addDisObjectEventListener("click",onTypeHandler);
         m_type5.addDisObjectEventListener("click",onTypeHandler);
      }
      
      private function removeListerner() : void
      {
         Global.g_LocalEvents.removeEventListener("ACHIEVE_GET_REMAIN_MED",updateMedList);
         m_pre.removeDisObjectEventListener("click",onPreHandler);
         m_nex.removeDisObjectEventListener("click",onNexHandler);
         m_check.removeDisObjectEventListener("click",onCheckHandler);
         m_type0.removeDisObjectEventListener("click",onTypeHandler);
         m_type1.removeDisObjectEventListener("click",onTypeHandler);
         m_type2.removeDisObjectEventListener("click",onTypeHandler);
         m_type3.removeDisObjectEventListener("click",onTypeHandler);
         m_type4.removeDisObjectEventListener("click",onTypeHandler);
         m_type5.removeDisObjectEventListener("click",onTypeHandler);
      }
      
      private function onGetHandler(param1:MouseEvent) : void
      {
      }
      
      private function onPreTHandler(param1:MouseEvent) : void
      {
      }
      
      private function onNexTHandler(param1:MouseEvent) : void
      {
      }
      
      private function onPreHandler(param1:MouseEvent) : void
      {
         if(m_curIdxItm - 5 >= 0)
         {
            m_curIdxItm -= 5;
            m_curIdxItm2 = m_curIdxItm + 5;
         }
         updateItems();
      }
      
      private function onNexHandler(param1:MouseEvent) : void
      {
         if(m_curIdxItm + 5 < m_curMedalList.length)
         {
            m_curIdxItm += 5;
            if(m_curIdxItm2 + 5 < m_curMedalList.length)
            {
               m_curIdxItm2 += 5;
            }
            else
            {
               m_curIdxItm2 = m_curMedalList.length;
            }
         }
         updateItems();
      }
      
      private function onCheckHandler(param1:MouseEvent) : void
      {
         AchieveControl.getInstance().openAchieveCheckPanel();
      }
      
      private function onTypeHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            if(_loc2_.name == m_butts[_loc3_])
            {
               break;
            }
            _loc3_++;
         }
         m_curType = m_typeArr[m_curIdx + _loc3_];
         if(m_preType == m_curType)
         {
            return;
         }
         updateType();
         m_preType = m_curType;
         _loc4_ = 0;
         while(_loc4_ < 6)
         {
            if(_loc4_ != _loc3_)
            {
               m_typeArr2[_loc4_].selected = false;
            }
            else
            {
               m_typeArr2[_loc4_].selected = true;
            }
            _loc4_++;
         }
      }
      
      public function set lighting(param1:Boolean) : void
      {
         if(param1)
         {
            m_Lighting.play();
            m_Lighting.visible = true;
         }
         else
         {
            m_Lighting.stop();
            m_Lighting.visible = false;
         }
      }
      
      public function updateType() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Boolean = true;
         _loc1_ = 0;
         while(_loc1_ < m_medList.length)
         {
            if(m_medList[_loc1_].type == m_curType)
            {
               _loc2_ = false;
               break;
            }
            _loc1_++;
         }
         if(_loc2_)
         {
            return;
         }
         m_curMedalList.splice(0,m_curMedalList.length);
         _loc1_ = 0;
         while(_loc1_ < m_medList.length)
         {
            if(m_medList[_loc1_].type == m_curType)
            {
               m_curMedalList.push(m_medList[_loc1_]);
               if(m_curIdxItm2 <= 6)
               {
                  m_curIdxItm2 = m_curIdxItm2 + 1;
               }
            }
            _loc1_++;
         }
         m_curMedalList.sort(sortFunction2);
         m_curIdxItm = 0;
         m_curIdxItm2 = m_curIdxItm2 > 6 ? 6 : m_curIdxItm2;
         m_curIdxItm2 = m_curIdxItm2 > m_curMedalList.length ? m_curMedalList.length : m_curIdxItm2;
         updateItems();
      }
      
      private function initPass() : void
      {
      }
      
      public function updateMedList(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:* = undefined;
         m_medList = MedalModel.getInstance().medalList;
         m_pointMedal = MedalModel.getInstance().pointMedal;
         m_point.text = m_pointMedal.toString();
         m_curIdx2 = 1;
         m_curIdxItm2 = 1;
         m_medList.sort(sortFunction);
         m_typesL[0].text = m_medList[0].mainName;
         m_typesL[0].visible = true;
         m_curMedalList.splice(0,m_curMedalList.length);
         _loc3_ = int(m_medList[0].type);
         m_typeArr = [];
         m_typeArr.push(_loc3_);
         _loc2_ = 0;
         while(_loc2_ < m_medList.length)
         {
            if(m_typeArr[m_typeArr.length - 1] != m_medList[_loc2_].type)
            {
               m_typeArr.push(m_medList[_loc2_].type);
               if(m_curIdx2 < 6)
               {
                  m_typesL[m_curIdx2].text = m_medList[_loc2_].mainName;
                  m_typesL[m_curIdx2].visible = true;
                  m_curIdx2 = m_curIdx2 + 1;
               }
            }
            if(m_medList[_loc2_].type == _loc3_)
            {
               m_curMedalList.push(m_medList[_loc2_]);
               if(m_curIdxItm2 <= 6)
               {
                  m_curIdxItm2 = m_curIdxItm2 + 1;
               }
            }
            _loc2_++;
         }
         m_curMedalList.sort(sortFunction2);
         initMedal();
         resetType();
         updateItems();
      }
      
      private function resetType() : void
      {
         var _loc1_:int = 0;
         m_curIdxItm = 0;
         m_curIdx = 0;
         m_curType = m_medList[0].type;
         if(m_preType == m_curType)
         {
            return;
         }
         m_preType = m_curType;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            if(_loc1_ != 0)
            {
               m_typeArr2[_loc1_].selected = false;
            }
            else
            {
               m_typeArr2[_loc1_].selected = true;
            }
            _loc1_++;
         }
      }
      
      private function packItem() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:Array = [];
         _loc2_ = m_curIdxItm;
         while(_loc2_ < m_curIdxItm2)
         {
            _loc3_ = [];
            _loc3_.push(m_curMedalList[_loc2_].name,m_curMedalList[_loc2_].desc,m_curMedalList[_loc2_].prog,m_curMedalList[_loc2_].curPro,m_curMedalList[_loc2_].point);
            _loc1_.push(_loc3_);
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function updateItems() : void
      {
         var _loc2_:int = 0;
         if(!m_curMedalList)
         {
            return;
         }
         var _loc1_:Array = packItem();
         _loc2_ = 0;
         while(_loc2_ < m_items.length)
         {
            m_items[_loc2_].updateData(_loc1_[_loc2_]);
            _loc2_++;
         }
         pageSize();
      }
      
      public function pageSize() : void
      {
         if(!m_curMedalList)
         {
            m_total = 1;
            return;
         }
         m_total = Math.ceil(m_curMedalList.length / 5);
         m_now.text = (int(m_curIdxItm / 5 + 1)).toString() + "/" + m_total.toString();
      }
      
      private function sortFunction(param1:MedalData, param2:MedalData) : int
      {
         if(param1.type < param2.type)
         {
            return -1;
         }
         if(param1.type > param2.type)
         {
            return 1;
         }
         return 0;
      }
      
      private function sortFunction2(param1:MedalData, param2:MedalData) : int
      {
         if(param1.finished < param2.finished)
         {
            return 1;
         }
         if(param1.finished > param2.finished)
         {
            return -1;
         }
         if(param1.Id < param2.Id)
         {
            return -1;
         }
         if(param1.Id > param2.Id)
         {
            return 1;
         }
         return 0;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListerner();
      }
   }
}

