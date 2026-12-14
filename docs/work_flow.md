# Notice 101 — Assignment Guide

এই ডকুমেন্টটি `Assessment Brief.pdf`-এর ভিত্তিতে তৈরি। এতে assignment-এর লক্ষ্য, বাধ্যতামূলক কাজ, নিয়ম, যাচাই এবং জমা দেওয়ার উপকরণগুলো এক জায়গায় সাজানো হয়েছে। PDF-এর কিছু বাংলা mock-data field text extraction-এ বিকৃত এসেছে; তাই সেগুলোর বানান অনুমান করে এখানে লেখা হয়নি।

## ১. Assignment-এর লক্ষ্য

Flutter-এ একটি ছোট notice board বানাতে হবে, যেখানে শিক্ষার্থীরা সব notice দেখতে পারবে, কোনগুলো unread তা সহজে বুঝবে, এবং notice-এ tap করলে আলাদা detail screen-এ না গিয়ে list-এর মধ্যেই card expand হয়ে পুরো লেখা দেখাবে। Notice খোলার সঙ্গে সঙ্গে সেটি read হিসেবে চিহ্নিত হবে। Save ব্যর্থ হলে app-কে আগের unread state ফিরিয়ে আনতে হবে এবং ব্যবহারকারীকে ভদ্রভাবে Retry করার সুযোগ দিতে হবে।

মূল কাজটি ভালোভাবে শেষ করাকে অতিরিক্ত feature শুরু করার চেয়ে বেশি গুরুত্ব দিতে বলা হয়েছে। AI tools ব্যবহার করা যাবে, তবে জমা দেওয়া প্রতিটি file এবং design choice সম্পর্কে নিজের পরিষ্কার ধারণা থাকতে হবে।

## ২. মূল UI ও আচরণ

- একটি notice list/single-screen experience তৈরি করো। Brief-এ তিনটি অবস্থা দেখানো হয়েছে: Notices, Notice opened (in place), এবং Save failed (rollback)।
- `All` ও `Unread` filter chip রাখো; unread count badge-ও দেখাও।
- Unread notice যেন শুধু রঙের পার্থক্যে বোঝা না যায়। Badge, icon, label, weight বা অন্য visual cue দিয়ে unread-কে স্পষ্ট করো। Read item তুলনামূলকভাবে subdued হবে।
- Notice tap করলে card-টি inline expand হয়ে full body দেখাবে; আলাদা detail page/screen বানাবে না। একই সময়ে notice read হবে এবং unread count সঙ্গে সঙ্গে কমবে।
- `Mark all read` action দিতে হবে। Single notice read এবং mark-all দুটোতেই optimistic update করো, কিন্তু save ব্যর্থ হলে আগের state rollback করো।
- Save failure-এর পর item আবার unread দেখাবে এবং snackbar-এ Retry থাকবে। Raw exception/error text ব্যবহারকারীকে দেখাবে না।
- Double tap বা দ্রুত repeated action থেকে duplicate save/update যেন না হয়, তা guard করো।
- Pull-to-refresh সমর্থন করতে হবে।
- Unread filter-এ কোনো item না থাকলে friendly empty message দেখাও: “You're all caught up”.
- Read/unread flag local storage-এ persist হবে; app restart-এর পরও state বজায় থাকতে হবে.

## ৩. Fetch screen-এর state ও যাচাই

প্রতিটি list/fetch screen-এ নিচের তিনটি state implement করতে হবে এবং visually verify করতে হবে:

### Loading

- Skeleton placeholder দেখাও।
- State-verification নির্দেশনায় Mock API delay ৫ সেকেন্ড রেখে নিশ্চিত করতে বলা হয়েছে যে পুরো ৫ সেকেন্ড skeleton দেখা যায়।
- তবে Mock API অংশে স্বাভাবিক response delay “প্রায় half a second” বলা হয়েছে। Implementation-এ স্বাভাবিক demo delay ও loading-state যাচাইয়ের দীর্ঘ delay আলাদা debug/config setting দিয়ে নিয়ন্ত্রণ করলে দুই নির্দেশনাই পূরণ করা যাবে।

### Empty

- Mock API-র response সাময়িকভাবে comment out/শূন্য করে empty state দেখাও।
- Empty-state UI সঠিকভাবে দেখা যায় তা যাচাই করো।

### Error

- পরিষ্কার error message এবং Retry action দেখাও।
- Brief-এ internet বন্ধ করে error দেখানো এবং reconnect-এর পর Retry যাচাই করার কথা আছে। Mock API যেহেতু local/fake হতে পারে, একবারের জন্য load fail করানোর debug switch-ও ব্যবহার করা যাবে।
- Retry চাপলে request আবার হয় এবং সফল হলে list ফিরে আসে তা যাচাই করো।

## ৪. Data ও Mock API

- Real server/API লাগবে না। Local JSON-ভিত্তিক fake API বা Dio mock adapter ব্যবহার করো; plain fake class-ও অনুমোদিত।
- Notice data repository-এর মাধ্যমে আনতে হবে; UI/screen থেকে সরাসরি data layer import করা যাবে না।
- Mock data requirement: English ও Bangla-তে ১২টি fictional notice, প্রতিটিতে category, time/published time এবং read flag থাকবে। JSON example-এ `id`, `category`, `title_en`, `title_bn`, `body_en`, `body_bn`, `published_at`, `is_read` field দেখানো হয়েছে।
- PDF-এর sample-এ ১২টির কথা বলা হলেও দৃশ্যমান JSON উদাহরণে ৫টি notice object আছে। Requirement হিসেবে ১২টিই পূরণ করো; sample-টি schema/format reference হিসেবে ধরো.
- Data-তে random failure করো না। Debug switch-এ পরের load বা save-টি একবার ব্যর্থ করার option রাখো, যাতে error ও rollback বারবার একইভাবে দেখানো যায়; fail হওয়ার পর switch নিজে reset হবে।
- Mock API read flag memory-তে রাখবে, সফল read-এর পরের GET-এ updated state ফেরত দেবে। একই read flags local storage-এও সংরক্ষণ করতে হবে।

### Mock endpoint contract

| Method ও path | প্রত্যাশিত response/আচরণ |
|---|---|
| `GET /notices` | `200`, `{ server_time, notices: [...] }`; সব notice |
| `GET /notices?filter=unread` | একই response shape; শুধু `is_read: false` notice |
| `POST /notices/{id}/read` | `200`, `{ id, is_read: true }`; একটি notice read |
| `POST /notices/read-all` | `200`, `{ updated: <count> }`; সব notice read |

## ৫. Technology ও code architecture-এর নিয়ম

- Latest stable Flutter এবং Dart 3 ব্যবহার করো।
- Brief-এ নির্দিষ্ট stack: `flutter_riverpod`, `riverpod_annotation` code generation, `go_router`, `dio`, `freezed`, এবং localization-এর জন্য `easy_localization`।
- Feature folder convention: `features/<name>/{data,domain,presentation}`।
- Screen/presentation code data layer import করবে না; domain/repository boundary দিয়ে data access করবে।
- English ও Bangla localization থাকতে হবে; user-facing text hard-code করবে না।
- Color ও spacing theme থেকে নাও। Light এবং dark mode সমর্থন করো।
- Mock data ছাড়া বাস্তব API key বা secret যোগ করবে না।
- `flutter analyze` clean এবং code formatted হতে হবে।

## ৬. Visual direction ও optional bonus

Design mood হবে শান্ত, পরিষ্কার, দ্রুত scan করা যায় এমন। Suggested palette:

- Cyan: `#0891B2`
- Light cyan: `#E6F6FA`
- Dark text: `#0F2530`
- Error/accent red: `#E5484D`

Bonus feature-গুলো optional; core requirement শেষ হওয়ার পর বিবেচনা করো:

- Category filter chips
- Swipe করে read/unread, undo-সহ
- Link থাকলে attachment chip

## ৭. জমা দেওয়ার Deliverables

- কমপক্ষে ৩টি meaningful commit-সহ Git repository।
- `flutter analyze`-এ error/warning ছাড়া clean result এবং formatted code।
- README-তে:
  - কীভাবে app run করতে হয়
  - গুরুত্বপূর্ণ technical/design decision
  - সময়ের কারণে কোন feature বাদ গেছে (what you cut)
  - আরও সময় পেলে কী করা হতো
  - AI usage log: ব্যবহৃত সব prompt একটি একটি করে file-এ; README-তে সেই log-এর উল্লেখ/link দিতে হবে।
- একটি ফোনে প্রতিটি screen/state-এর screenshot।
- ৩০ সেকেন্ডের screen recording।

## ৮. কাজের প্রস্তাবিত ক্রম

1. PDF-এর wireframe দেখে screen structure ও core interaction বুঝে নাও।
2. ১২টি bilingual mock notice ও model তৈরি করো।
3. Data, domain/repository এবং presentation layer আলাদা করে feature structure বানাও।
4. All/Unread list, unread count, inline expand/read এবং mark-all read তৈরি করো।
5. Local persistence যোগ করো এবং restart-এর পর state যাচাই করো।
6. Loading skeleton, empty, error/retry এবং pull-to-refresh যোগ করো।
7. Fail-once debug switch দিয়ে optimistic save rollback ও snackbar Retry যাচাই করো।
8. Localization, theme colors/spacing, light/dark mode সম্পন্ন করো।
9. Format করে `flutter analyze` চালাও; screenshots ও ৩০ সেকেন্ডের recording নাও।
10. Meaningful commit তৈরি করো এবং README/AI prompt log পূরণ করো।

## ৯. জমার আগে Checklist

- [ ] ১২টি fictional notice আছে; title ও body English/Bangla-তে আছে।
- [ ] All/Unread filter ও সঠিক unread count কাজ করে।
- [ ] Notice inline expand হয়, open হলেই read হয়; detail screen নেই।
- [ ] Mark all read এবং single read optimistic; failed save-এ rollback হয়।
- [ ] Retry snackbar আছে; ব্যবহারকারী raw error দেখে না; repeated tap আটকানো।
- [ ] Read state app restart-এর পর থাকে।
- [ ] Pull-to-refresh, loading skeleton, empty ও retryable error state আছে।
- [ ] “You're all caught up” unread-empty view-তে দেখা যায়।
- [ ] English/Bangla localization, light/dark theme আছে; hard-coded user-facing text নেই।
- [ ] `flutter analyze` clean, code formatted।
- [ ] Git-এ অন্তত ৩টি অর্থবহ commit।
- [ ] README এবং AI prompt log সম্পূর্ণ।
- [ ] সব screen/state-এর screenshot এবং ৩০ সেকেন্ডের screen recording সংযুক্ত।

## ১০. Brief-এ যে বিষয়গুলো খেয়াল রাখতে হবে

- Loading যাচাইয়ের অংশে ৫ সেকেন্ড delay বলা হয়েছে, আর Mock API-এর সাধারণ আচরণে প্রায় আধা সেকেন্ড delay বলা হয়েছে। Debug-configurable delay দিয়ে normal mode-এ আধা সেকেন্ড এবং loading verification-এ ৫ সেকেন্ড দেখানো সবচেয়ে সরল মিল।
- Mock JSON বর্ণনায় ১২ notice চাওয়া, কিন্তু PDF-এর দৃশ্যমান JSON snippet-এ ৫টি sample object আছে। Submission-এ স্পষ্ট requirement অনুযায়ী ১২টি রাখো।
- PDF text extraction-এ Bangla sample value-গুলো বিকৃত হয়েছে; সেগুলোকে হুবহু copy না করে সঠিক বাংলা notice text নিজে দাও।



