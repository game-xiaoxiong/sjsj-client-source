package ui.soul.detailAttr
{
   import cfg.Global;
   import data.mentalMethod.MentalMethodAttrXmlData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import wx.component.ItemRenderer;
   import wx.core.ISelectable;
   
   public class DetailAttrRender extends ItemRenderer implements ISelectable
   {
      
      private var m_achRender:MovieClip;
      
      private var m_mcAttack:MovieClip;
      
      private var m_mcDefense:MovieClip;
      
      private var m_txtAtkName:F_label;
      
      private var m_txtAtkValue:F_label;
      
      private var m_txtDefName:F_label;
      
      private var m_txtDefValue:F_label;
      
      private var m_tipAtk:F_itemTip;
      
      private var m_tipDef:F_itemTip;
      
      private var m_atkAttrXml:MentalMethodAttrXmlData;
      
      private var m_defAttrXml:MentalMethodAttrXmlData;
      
      public function DetailAttrRender()
      {
         super();
         initUI();
      }
      
      override public function newInstance() : *
      {
         return new DetailAttrRender();
      }
      
      private function initUI() : void
      {
         m_achRender = Global.g_ResourcesManager.getResForDisObj("SJ_DetailAttr_Render") as MovieClip;
         m_mcAttack = m_achRender["fla_mcAttack"];
         m_mcDefense = m_achRender["fla_mcDefense"];
         m_tipAtk = new F_itemTip(m_mcAttack);
         m_tipDef = new F_itemTip(m_mcDefense);
         m_txtAtkName = new F_label(m_mcAttack["fla_txtDefName"]);
         m_txtAtkValue = new F_label(m_mcAttack["fla_txtDefValue"]);
         m_txtDefValue = new F_label(m_mcDefense["fla_txtDefValue"]);
         m_txtDefName = new F_label(m_mcDefense["fla_txtDefName"]);
         mouseChildren = true;
         addElement(m_achRender);
         invalidateSize();
         initListener();
      }
      
      public function openInit() : void
      {
         initListener();
         initBackGround();
      }
      
      private function initBackGround() : void
      {
      }
      
      private function initListener() : void
      {
      }
      
      private function removeListener() : void
      {
      }
      
      public function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function onOtherMouseClick(param1:LocalEvent) : void
      {
      }
      
      public function updateAchInfo(param1:int) : void
      {
         m_atkAttrXml = SoulDetailAttrControl.getInstance().getAtkAttrList()[param1];
         m_defAttrXml = SoulDetailAttrControl.getInstance().getDefAttrList()[param1];
         if(m_atkAttrXml)
         {
            this.m_txtAtkName.text = m_atkAttrXml.name + ":";
            m_tipAtk.tipContent = m_atkAttrXml.attrDesc + "\n" + SoulDetailAttrControl.getInstance().getAttrLimitByEntryId(m_atkAttrXml.id);
            this.m_txtAtkValue.text = getAttrValue(m_atkAttrXml);
         }
         else
         {
            this.m_txtAtkName.text = "";
            m_tipAtk.tipContent = "";
            this.m_txtAtkValue.text = "";
         }
         if(m_defAttrXml)
         {
            this.m_txtDefName.text = m_defAttrXml.name + ":";
            m_tipDef.tipContent = m_defAttrXml.attrDesc + "\n" + SoulDetailAttrControl.getInstance().getAttrLimitByEntryId(m_defAttrXml.id);
            this.m_txtDefValue.text = getAttrValue(m_defAttrXml);
         }
         else
         {
            m_tipDef.tipContent = "";
            this.m_txtDefValue.text = "";
            this.m_txtDefName.text = "";
         }
      }
      
      private function getAttrValueDesc(param1:MentalMethodAttrXmlData) : String
      {
         var _loc3_:int = 0;
         var _loc2_:String = "";
         if(param1.id >= 100 && param1.id <= 107)
         {
            _loc3_ = int(SoulAttrCalculater.getAttrIdx(param1.attr));
            _loc2_ = param1.attrDesc + SoulAttrCalculater.getInstance().getArrrValueDesc(_loc3_);
         }
         else
         {
            _loc2_ = param1.attrDesc;
         }
         return _loc2_;
      }
      
      private function getAttrValue(param1:MentalMethodAttrXmlData) : String
      {
         var _loc3_:int = 0;
         var _loc2_:String = "";
         if(param1.id >= 100 && param1.id <= 107)
         {
            _loc3_ = int(SoulAttrCalculater.getAttrIdx(param1.attr));
            _loc2_ += SoulAttrCalculater.getInstance().getFinalAttr(_loc3_);
         }
         else
         {
            _loc2_ += SoulDetailAttrControl.getInstance().getAttrByEntryId(param1.id).toString();
         }
         return _loc2_;
      }
      
      override public function get data() : Object
      {
         return m_achData;
      }
      
      override public function set data(param1:Object) : void
      {
         updateAchInfo(param1);
      }
      
      override protected function measure() : void
      {
         super.measure();
         if(!m_achRender)
         {
            return;
         }
         measuredHeight = m_achRender.height + 4;
         measuredWidth = m_achRender.width;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(!param1)
         {
            destroy();
         }
      }
      
      public function get selected() : Boolean
      {
         return m_selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_selected = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         removeListener();
      }
   }
}

